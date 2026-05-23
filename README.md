# E-Commerce Sales Data Pipeline

A batch data engineering project that processes e-commerce transactional data using Microsoft Fabric, PySpark, and SQL — following a medallion architecture (Bronze → Silver → Gold).

## What This Project Does

Raw CSV files (customers, orders, products) are ingested and progressively cleaned and aggregated across three layers:

- **Bronze** — Raw data landed as-is from source files
- **Silver** — Cleaned data: nulls handled, duplicates removed, types fixed
- **Gold** — Business-level aggregations: monthly revenue, top products, customer segments

The Gold layer tables are ready for direct connection to Power BI for reporting.

## Dataset

| File | Rows | Description |
|------|------|-------------|
| `customers.csv` | 500 | Customer profiles with city and join date |
| `products.csv` | 25 | Product catalog with category and price |
| `orders.csv` | 50,000 | Order transactions with status and amount |

## Tech Stack

- **Microsoft Fabric** (Lakehouse + Notebooks + SQL Analytics Endpoint)
- **PySpark** for data transformation
- **Delta Lake** for storage
- **SQL** for Gold layer analytics
- **Power BI** for basic dashboard

## Project Structure

```
ecommerce-sales-pipeline/
├── data/
│   ├── customers.csv
│   ├── products.csv
│   └── orders.csv
├── notebooks/
│   ├── 01_bronze_ingestion.ipynb
│   ├── 02_silver_transformation.ipynb
│   └── 03_gold_aggregations.ipynb
└── sql/
    └── gold_analysis_queries.sql
```

## How to Run

1. Create a Lakehouse in Microsoft Fabric
2. Upload files from `data/` to the Lakehouse `Files/raw/ecommerce/` path
3. Run notebooks in order: `01` → `02` → `03`
4. Use SQL queries from `sql/` in the SQL Analytics Endpoint
5. Connect Power BI to the Gold tables for dashboards

## Key Findings from the Data

- ~60% of orders had `Delivered` status; these were used for revenue analysis
- Top revenue category: **Electronics**
- Monthly revenue was consistent across 2023 with minor spikes in Q4
- Customer segmentation: ~15% Premium, ~40% Regular, ~45% Occasional

## What I Learned

- How to structure data across Bronze/Silver/Gold layers and why each exists
- PySpark joins, aggregations, and window functions
- Delta Lake advantages (ACID, time travel) over plain Parquet
- Connecting Fabric Lakehouse tables to Power BI directly
