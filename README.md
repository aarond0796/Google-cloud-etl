# 🌦️ Weather Data ETL Pipeline (Open-Meteo → BigQuery)

## 📌 Project Overview

This project builds a simple end-to-end data pipeline that extracts real-time weather data from the Open-Meteo API, stores raw data in a data warehouse, transforms it using SQL, and creates a clean analytics-ready dataset.

The goal is to demonstrate a basic **ETL workflow using Python and Google BigQuery**.
## 🏗️ Architecture
Open-Meteo API
↓
Raw Data Table (BigQuery)
↓
SQL Transformation
↓
Clean/Transformed Table (BigQuery)


---

## 🧰 Tech Stack

- Python (pandas, requests)
- SQL
- Google BigQuery (Data Warehouse)
- Open-Meteo Weather API

---

## 📊 Dataset

### Raw Table: `weather_raw`
- time (STRING)
- temperature (FLOAT)
- humidity (FLOAT)

### Clean Table: `weather_transformed`
- timestamp (TIMESTAMP)
- temperature (FLOAT)
- humidity (FLOAT)
- location (STRING)

---

## 🔄 ETL Process

### 1. Extract
Weather data is pulled from the Open-Meteo API using Python.

### 2. Load (Raw Layer)
The raw JSON data is loaded into BigQuery without modification.

### 3. Transform (SQL Layer)
SQL is used to:
- Convert time → TIMESTAMP
- Add location field (e.g., Berlin)
- Create a clean analytics-ready table

---

## 📌 Example SQL Transformation

```sql
CREATE OR REPLACE TABLE `projecta-493711.Weather.weather_transformed` AS
SELECT
  PARSE_TIMESTAMP('%Y-%m-%dT%H:%M', time) AS timestamp,
  temperature,
  humidity,
  "Berlin" AS location
FROM `projecta-493711.Weather.weather_raw`;
