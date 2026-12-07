# Climate Data Management System

CSCI 370 - Fall 2026
Group 20

## Team Members

- Mickey Avalos-Arellano
- Rabbani Nzeza
- Sean Sung

## Overview

A database-driven application for managing and analyzing
temperature change, fire emissions, and agricultural emissions.

## Technologies

- Python
- Streamlit
- PostgreSQL 17
- Psycopg
- Pandas
- Docker
- pgAdmin 4

## Features

- Browse, filter, and search climate records
- Retrieve individual records using primary keys
- Insert and update database records
- Visualize annual climate trends
- Compare temperature change and fire emissions
- Export displayed records as CSV files
- Enforce database integrity constraints

## Database

- Temperature Change on Land: 2,210 records
- Fire Emissions: 1,168 records
- Agricultural Emissions: 1,904 records
- Total climate records: 5,282
- Five tables and three analytical views

## Setup

Install the Python dependencies:

    python -m pip install -r requirements.txt

Restore climate_project.sql into an empty PostgreSQL
database named climate_project.

The application connects to localhost:5432 using course_user.
Set the PostgreSQL password in PowerShell:

    $env:DB_PASSWORD = Read-Host "Enter PostgreSQL password"

Launch the application:

    python -m streamlit run app.py

Open http://localhost:8501 in a web browser.

## Repository Contents

- app.py: Streamlit application
- schema.sql: Database schema
- climate_project.sql: Complete database export
- requirements.txt: Python dependencies
- data/: Exported climate datasets
