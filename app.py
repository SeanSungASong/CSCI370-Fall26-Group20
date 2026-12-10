import os
from decimal import Decimal, InvalidOperation
from collections import Counter

import pandas as pd
import psycopg
from psycopg import sql
from psycopg.rows import dict_row
import streamlit as st


st.set_page_config(page_title="Climate Data Management System", layout="wide")

# Each dataset has its own primary key and measurement series.
DATASETS = {
    "Temperature Change on Land": {
        "table": "temp_change_land",
        "key": ("area_code", "element_code", "month_code", "year_code"),
        "series": ("area_code", "element_code", "unit"),
        "search": ("area", "element", "month", "unit"),
    },
    "Fire Emissions": {
        "table": "emission_from_fire",
        "key": ("area_code", "item_code", "element_code", "year", "source_code"),
        "series": ("area_code", "element_code", "item_code", "source_code", "unit"),
        "search": ("area", "element", "item", "source", "unit"),
    },
    "Agricultural Emissions": {
        "table": "agemissions",
        "key": ("area_code", "element_code", "item_code", "year"),
        "series": ("area_code", "element_code", "item_code", "unit"),
        "search": ("area", "element", "item", "unit"),
    },
}


# Friendly names are for display only. SQL still uses the actual column names.
FIELD_NAMES = {
    "domain_code": "Dataset code", "domain": "Dataset",
    "area_code": "Country code", "area": "Country",
    "element_code": "Measurement code", "element": "Measurement",
    "month_code": "Month / period code", "month": "Month / period",
    "item_code": "Activity / category code", "item": "Activity / category",
    "year_code": "Year code", "year": "Year",
    "source_code": "Data source code", "source": "Data source",
    "unit": "Unit", "value": "Measurement value", "flag": "Data quality code",
    "flag_description": "Data quality / status",
}

UNIT_NAMES = {"kt": "kilotonnes (kt)", "TJ": "terajoules (TJ)",
              "°C": "degrees Celsius (°C)"}


def named_value(record, field, code_field):
    return str(record.get(field) or f"Code {record.get(code_field)}")


def record_label(record):
    # Use the descriptions stored alongside the primary key, not guessed codes.
    parts = [named_value(record, "area", "area_code"),
             named_value(record, "element", "element_code")]
    if "month_code" in record:
        parts.append(named_value(record, "month", "month_code"))
    if "item_code" in record:
        parts.append(named_value(record, "item", "item_code"))
    parts.append(str(record.get("year")))
    if "source_code" in record:
        parts.append(named_value(record, "source", "source_code"))
    return " | ".join(parts)


def friendly_record(record):
    fields = [("Country", named_value(record, "area", "area_code")),
              ("Measurement", named_value(record, "element", "element_code"))]
    if "month_code" in record:
        fields.append(("Month / period", named_value(record, "month", "month_code")))
    if "item_code" in record:
        fields.append(("Activity / category", named_value(record, "item", "item_code")))
    fields.append(("Year", str(record["year"])))
    if "source_code" in record:
        fields.append(("Data source", named_value(record, "source", "source_code")))
    unit = record.get("unit")
    fields.extend([
        ("Measurement value", str(record["value"])),
        ("Unit", UNIT_NAMES.get(unit, unit or "Not specified")),
        ("Data quality / status", record.get("flag_description") or record.get("flag") or "Not specified"),
    ])
    st.table(pd.DataFrame(fields, columns=["Attribute", "Value"]).set_index("Attribute"))


def get_connection():
    return psycopg.connect(
        host="localhost",
        port=5432,
        dbname="climate_project",
        user="course_user",
        password=os.environ["DB_PASSWORD"],
        row_factory=dict_row,
        connect_timeout=5,
    )


def run_query(query, params=()):
    # The connection commits successful writes and rolls back failed writes.
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(query, params)
            return cur.fetchall() if cur.description else []


def show_rows(rows):
    st.dataframe(pd.DataFrame(rows), hide_index=True, width="stretch")


def show_error(error):
    st.error(str(error))


def table_id(table):
    return sql.Identifier("public", table)


def identifiers(columns):
    return sql.SQL(", ").join(map(sql.Identifier, columns))


def key_where(columns):
    return sql.SQL(" AND ").join(
        sql.SQL("{} IS NOT DISTINCT FROM %s").format(sql.Identifier(c))
        for c in columns
    )


def numeric_value(text):
    try:
        value = Decimal(text)
    except InvalidOperation:
        raise ValueError("Enter a valid numeric measurement.")
    if not value.is_finite():
        raise ValueError("Measurement must be finite.")
    return value


def show_change(table):
    change = st.session_state.get(f"change_{table}")
    if change:
        operation, before, after = change
        st.success(f"{operation} successful. The result was returned by PostgreSQL.")
        st.markdown("**Before**")
        if before:
            show_rows(before)
        else:
            st.write("No record existed with this primary key.")
        st.markdown("**After**")
        if after:
            show_rows(after)
        else:
            st.write("No record remains with this primary key.")
        if st.button("Clear result", key=f"clear_{table}"):
            del st.session_state[f"change_{table}"]
            st.rerun()


def annual_trend(config, record):
    table = config["table"]
    columns = config["series"]
    where = key_where(columns)
    # Temperature uses monthly observations only; emissions are kept in a
    # single item, element, unit and (for fire) source to avoid mixed totals.
    if table == "temp_change_land":
        where += sql.SQL(" AND month_code BETWEEN 7001 AND 7012")
        aggregate = sql.SQL("AVG(value)")
        label = "Average monthly measurement"
    else:
        aggregate = sql.SQL("SUM(value)")
        label = "Annual measurement for selected series"
    query = sql.SQL("""
        SELECT year, ROUND({}, 6) AS annual_value
        FROM {} WHERE {}
        GROUP BY year ORDER BY year
    """).format(aggregate, table_id(table), where)
    rows = run_query(query, tuple(record[c] for c in columns))
    if not rows:
        st.info("No annual trend is available for this series.")
        return
    st.caption(f"{label} ({record.get('unit') or 'unit unspecified'}), all available years.")
    frame = pd.DataFrame(rows)
    frame["annual_value"] = frame["annual_value"].astype(float)
    st.line_chart(frame, x="year", y="annual_value")
    show_rows(rows)


def update_record(config, record, token):
    table = config["table"]
    columns = config["key"]
    with st.form(f"update_{token}"):
        st.caption(record_label(record))
        value = st.text_input("New measurement value", value=str(record["value"]))
        submitted = st.form_submit_button("Update record")
    if submitted:
        try:
            new_value = numeric_value(value)
            keys = tuple(record[c] for c in columns)
            # Lock and read the actual old row in the same transaction.
            with get_connection() as conn:
                with conn.cursor() as cur:
                    cur.execute(sql.SQL("SELECT * FROM {} WHERE {} FOR UPDATE").format(
                        table_id(table), key_where(columns)), keys)
                    before = cur.fetchall()
                    if not before:
                        raise ValueError("The record no longer exists.")
                    cur.execute(sql.SQL("UPDATE {} SET value = %s WHERE {} RETURNING *").format(
                        table_id(table), key_where(columns)), (new_value, *keys))
                    after = cur.fetchall()
            st.session_state[f"change_{table}"] = ("UPDATE", before, after)
            st.rerun()
        except (psycopg.Error, ValueError) as error:
            show_error(error)


def insert_record(config, record, token):
    table = config["table"]
    st.caption("Use the selected record as a template. Change the primary key to an unused combination and keep codes, labels and units consistent with the source data.")
    with st.form(f"insert_{token}"):
        values = {}
        left, right = st.columns(2)
        for i, (column, old) in enumerate(record.items()):
            with (left if i % 2 == 0 else right):
                label = FIELD_NAMES.get(column, column)
                if column in config["key"]:
                    label += " (primary key)"
                values[column] = st.text_input(label, value="" if old is None else str(old), key=f"insert_{token}_{column}")
        submitted = st.form_submit_button("Insert record")
    if submitted:
        try:
            new_record = {}
            for column, value in values.items():
                if column.endswith("_code") and column != "domain_code" or column == "year":
                    new_record[column] = int(value)
                elif column == "value":
                    new_record[column] = numeric_value(value)
                else:
                    new_record[column] = value or None
            columns = tuple(new_record)
            query = sql.SQL("INSERT INTO {} ({}) VALUES ({}) RETURNING *").format(
                table_id(table), identifiers(columns),
                sql.SQL(", ").join(sql.Placeholder() for _ in columns),
            )
            after = run_query(query, tuple(new_record.values()))
            st.session_state[f"change_{table}"] = ("INSERT", [], after)
            st.rerun()
        except (psycopg.Error, ValueError) as error:
            show_error(error)


def delete_record(config, record, token):
    table = config["table"]
    columns = config["key"]
    st.warning("Deleting this record permanently removes it from PostgreSQL. Only delete records you intend to remove.")
    st.write(record_label(record))
    st.caption(f"Current value: {record['value']} {record.get('unit') or ''}")
    with st.form(f"delete_{token}", clear_on_submit=True):
        confirmed = st.checkbox("I confirm that I want to permanently delete this record.")
        submitted = st.form_submit_button("Delete record")
    if not submitted:
        return
    if not confirmed:
        st.warning("Check the confirmation box before deleting.")
        return
    try:
        keys = tuple(record[c] for c in columns)
        # Lock the row, confirm it still matches the displayed record, and
        # delete by the full composite primary key in a single transaction.
        with get_connection() as conn:
            with conn.cursor() as cur:
                cur.execute(sql.SQL("SELECT * FROM {} WHERE {} FOR UPDATE").format(
                    table_id(table), key_where(columns)), keys)
                before = cur.fetchall()
                if len(before) != 1 or before[0] != record:
                    raise ValueError("The record has changed or no longer exists. Refresh and try again.")
                cur.execute(sql.SQL("DELETE FROM {} WHERE {} RETURNING *").format(
                    table_id(table), key_where(columns)), keys)
                deleted = cur.fetchall()
                if len(deleted) != 1:
                    raise ValueError("Expected to delete exactly one record. No changes committed.")
                cur.execute(sql.SQL("SELECT * FROM {} WHERE {}").format(
                    table_id(table), key_where(columns)), keys)
                after = cur.fetchall()
                if after:
                    raise ValueError("The record still exists. No changes committed.")
        st.session_state[f"change_{table}"] = ("DELETE", deleted, after)
        st.session_state[f"reset_record_{table}"] = True
        st.rerun()
    except (psycopg.Error, ValueError) as error:
        show_error(error)


def dataset_page(config):
    table = config["table"]
    keys = config["key"]
    if st.session_state.pop(f"reset_record_{table}", False):
        st.session_state.pop(f"record_{table}", None)
    show_change(table)
    areas = run_query(sql.SQL("SELECT DISTINCT area_code, area FROM {} ORDER BY area_code, area").format(table_id(table)))
    years = run_query(sql.SQL("SELECT DISTINCT year FROM {} ORDER BY year DESC").format(table_id(table)))
    elements = run_query(sql.SQL("SELECT DISTINCT element_code, element FROM {} ORDER BY element_code, element").format(table_id(table)))
    a, b, c, d = st.columns(4)
    with a:
        area_options = [None] + list(dict.fromkeys(row["area_code"] for row in areas))
        names = {row["area_code"]: row["area"] for row in areas}
        area = st.selectbox("Area", area_options, format_func=lambda x: "All areas" if x is None else f"{names[x]} ({x})", key=f"area_{table}")
    with b:
        year = st.selectbox("Year", [None] + [row["year"] for row in years], format_func=lambda x: "All years" if x is None else str(x), key=f"year_{table}")
    with c:
        element_names = {row["element_code"]: row["element"] for row in elements}
        element = st.selectbox("Measurement", [None] + list(element_names),
            format_func=lambda x: "All measurements" if x is None else (element_names[x] or f"Code {x}"),
            key=f"element_{table}")
    with d:
        search = st.text_input("Search records", key=f"search_{table}", placeholder="Month, activity, unit, etc.")
    conditions, params = [], []
    if area is not None:
        conditions.append(sql.SQL("area_code = %s"))
        params.append(area)
    if year is not None:
        conditions.append(sql.SQL("year = %s"))
        params.append(year)
    if element is not None:
        conditions.append(sql.SQL("element_code = %s"))
        params.append(element)
    if search.strip():
        search_columns = tuple(dict.fromkeys((*config["search"], *keys)))
        conditions.append(sql.SQL("strpos(lower(concat_ws(' ', {})), lower(%s)) > 0").format(identifiers(search_columns)))
        params.append(search.strip())
    where = sql.SQL(" AND ").join(conditions) if conditions else sql.SQL("TRUE")
    count = run_query(sql.SQL("SELECT COUNT(*) AS total FROM {} WHERE {}").format(table_id(table), where), params)[0]["total"]
    rows = run_query(sql.SQL("SELECT * FROM {} WHERE {} ORDER BY {} LIMIT 500").format(table_id(table), where, identifiers(keys)), params)
    st.metric("Matching records", count)
    if not rows:
        st.info("No matching records. Adjust the filters to select a record.")
        return
    if count > len(rows):
        st.caption("Showing the first 500 matching records. Narrow the filters to find a specific record.")
    show_rows(rows)
    st.download_button("Download displayed records (CSV)", pd.DataFrame(rows).to_csv(index=False), f"{table}.csv", "text/csv", key=f"download_{table}")
    lookup = {tuple(row[k] for k in keys): row for row in rows}
    st.subheader("Record details")
    labels = {key: record_label(row) for key, row in lookup.items()}
    duplicates = Counter(labels.values())
    for key, label in labels.items():
        if duplicates[label] > 1:
            labels[key] = label + " | Codes: " + "/".join(map(str, key))
    selected = st.selectbox("Select a record", list(lookup),
        format_func=lambda k: labels[k], key=f"record_{table}")
    record = lookup[selected]
    token = table + "_" + "_".join(map(str, selected))
    friendly_record(record)
    with st.expander("Database attributes and primary key"):
        st.caption("Original SQL column names and stored values.")
        show_rows([record])
    with st.expander("Annual trend for selected measurement"):
        annual_trend(config, record)
    with st.expander("Update existing record"):
        update_record(config, record, token)
    with st.expander("Insert new record"):
        insert_record(config, record, token)
    with st.expander("Delete existing record"):
        delete_record(config, record, token)


def analytics_page():
    st.subheader("Climate analysis")
    views = {
        "Annual Temperature Trends": ("annual_temperature", ["avg_temperature_change"]),
        "Annual Fire Methane Emissions": ("annual_fire_ch4", ["total_fire_ch4_kt"]),
        "Temperature and Fire Comparison": ("temperature_fire_comparison", ["avg_temperature_change", "total_fire_ch4_kt"]),
    }
    label = st.selectbox("Analytical query", list(views))
    view, metrics = views[label]
    view_id = sql.Identifier("climate_analysis", view)
    areas = run_query(sql.SQL("SELECT DISTINCT area_code FROM {} ORDER BY area_code").format(view_id))
    if not areas:
        st.info("This view contains no records.")
        return
    area_code = st.selectbox("Area code", [row["area_code"] for row in areas], key=f"analytics_{view}")
    rows = run_query(sql.SQL("SELECT * FROM {} WHERE area_code = %s ORDER BY year").format(view_id), (area_code,))
    st.caption(f"Source: climate_analysis.{view}")
    show_rows(rows)
    if rows:
        frame = pd.DataFrame(rows)
        for metric in metrics:
            st.markdown("**" + metric.replace("_", " ").title() + "**")
            frame[metric] = frame[metric].astype(float)
            st.line_chart(frame, x="year", y=metric)
    if view == "temperature_fire_comparison":
        st.caption("The view joins temperature and fire records by area and year. The measurements have different units, so they are shown on separate charts. A relationship does not establish causation.")
    elif view == "annual_fire_ch4":
        st.caption("This existing database view sums matching methane records. Source and item categories may overlap; the result is not necessarily a deduplicated emissions inventory.")


st.title("Climate Data Management System")
st.caption("CSCI 370 | Group 20")
if "DB_PASSWORD" not in os.environ:
    st.error("Set DB_PASSWORD in PowerShell before starting Streamlit.")
    st.stop()

pages = st.tabs([*DATASETS, "Climate Analysis"])
for page, (name, config) in zip(pages, DATASETS.items()):
    with page:
        st.header(name)
        try:
            dataset_page(config)
        except psycopg.Error as error:
            show_error(error)
with pages[-1]:
    try:
        analytics_page()
    except psycopg.Error as error:
        show_error(error)
