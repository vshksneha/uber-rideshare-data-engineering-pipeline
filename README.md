# 🚗 Uber Ride-Share Data Engineering Project

![AWS](https://img.shields.io/badge/AWS-S3-orange)
![Snowflake](https://img.shields.io/badge/Snowflake-Data%20Warehouse-blue)
![dbt](https://img.shields.io/badge/dbt-Transformation-orange)
![Status](https://img.shields.io/badge/status-production--ready-success)

An end-to-end **data engineering pipeline** for ride-share analytics built using **AWS S3**, **Snowflake**, and **dbt**.  
This project follows **modern data engineering best practices**, including **medallion architecture**, **star schema modeling**, and **data quality validation**.

---

## 📌 Overview

This project transforms raw ride-share data into **analytics-ready datasets** through a scalable pipeline:

## AWS S3 → Snowflake Staging → Bronze → Silver → Gold



It is designed to simulate a **production-grade analytics system** used by ride-sharing platforms.

---

## 🏗️ Architecture

### 🔄 Data Flow
Raw Source Data (AWS S3)
↓
Snowflake Staging
↓
Bronze Layer (Raw)
↓
Silver Layer (Cleaned)
↓
Gold Layer (Analytics / BI)


---

## 🧰 Technology Stack

| Layer              | Technology     | Purpose |
|--------------------|--------------|--------|
| Storage            | AWS S3        | Raw data ingestion & archival |
| Data Warehouse     | Snowflake     | Scalable analytics storage |
| Transformation     | dbt           | SQL transformations, testing, documentation |

### 💡 Why This Stack?

- **AWS S3** → Cost-effective, scalable raw data storage  
- **Snowflake** → Elastic compute + high-performance analytics  
- **dbt** → Modular, testable, version-controlled transformations  

---

## 🪜 Medallion Architecture

### 🥉 Bronze Layer (Raw)
- Stores raw trip, driver, and vehicle data  
- Minimal transformations  
- Ensures **auditability & replay**

### 🥈 Silver Layer (Cleansed)
- Data cleaning and standardization  
- Joins and enrichment  
- Prepares structured datasets  

### 🥇 Gold Layer (Analytics)
- Star schema implementation  
- Fact and dimension tables  
- Business-level metrics and KPIs  

---

## 📊 Data Model (Gold Layer)

### ⭐ Fact Table
- `fact_trips`

### 📐 Dimension Tables
- `dim_drivers`
- `dim_riders`
- `dim_locations`
- `dim_time`

### 📈 Metrics Table
- `ride_metrics`

---

## 🚀 Key Features & Enhancements

### 📊 Advanced KPIs
- Driver Utilization Rate  
- Revenue per Location  
- Average Fare per KM  
- Peak Demand Hour Detection  

### ⏱️ Time Intelligence
- Dedicated `dim_time` table  
- `trip_duration_minutes` for time-based analytics  

### ✅ Data Quality & Testing
- Not-null & uniqueness tests  
- Accepted value validations  
- Anomaly detection:
  - Zero fare trips  
  - Negative trip durations  

### ⚡ Performance Optimization
- Snowflake clustering recommendations  
- Incremental model support  

---

## 📁 Project Structure
aws_dbt_snowflake_project/
├── dbt_project.yml
├── ExampleProfiles.yml
├── models/
│ ├── sources/
│ ├── bronze/
│ ├── silver/
│ ├── gold/
│ └── schema.yml
├── snapshots/
└── SourceData/


---

## ⚙️ Getting Started

### 📋 Prerequisites

- Python 3.12+
- dbt (with Snowflake adapter)
- Snowflake account & warehouse

---

### 🛠️ Setup

```bash
# 1. Create virtual environment
python -m venv .venv

# 2. Activate environment (Windows)
.venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt


🔧 Configure dbt Profile

Update:
~/.dbt/profiles.yml

Use: 
ExampleProfiles.yml

📥 Load Data

Upload CSV files into Snowflake staging tables:

trips.csv
drivers.csv
vehicles.csv

▶️ Running the Pipeline
dbt debug        # Validate setup
dbt run          # Execute models
dbt test         # Run data tests
dbt docs generate
dbt docs serve   # View documentation


📈 Scalability Considerations
🔁 Incremental models for large datasets
❄️ Snowflake clustering on:
trip_date
driver_id
🧱 Keep Bronze layer immutable
⭐ Star schema for fast analytics queries
🌍 Real-World Use Case

This pipeline enables a ride-sharing platform to:

Monitor driver performance
Analyze location-based revenue
Detect peak demand patterns
Track operational efficiency

It is designed to be scalable, maintainable, and production-ready.

🤝 Contributing

Contributions are welcome!

Fork the repository
Create a feature branch
Commit your changes
Open a Pull Request
📝 License

This project is licensed under the MIT License.

✨ Author

Sneha Baral BK
💻 Data Engineering Intern | Final Year CSE Student