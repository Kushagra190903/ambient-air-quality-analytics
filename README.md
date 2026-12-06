# Ambient Air Quality Modelling and Analytics (Delhi, 2017–2023)

Undergraduate thesis · Department of Civil Engineering, BITS Pilani · Dec 2025 – May 2026
Supervisor: Prof. Anupam Singhal

## Overview
This project studies long-term trends, seasonality and variability in Delhi's air quality using hourly data from the city's monitoring network. This repository contains the data pipeline and the analysis stage of the thesis.

## Presentation
- [Thesis presentation (PowerPoint)](docs/Delhi_AQI_Thesis_Presentation.pptx)
- [Thesis presentation (PDF)](docs/Delhi_AQI_Thesis_Presentation.pdf)

## Data
- 1,725,370 hourly AQI records from 38 monitoring stations (CPCB, DPCC, IMD, IITM), 2017–2023
- Station-wise CSV files in different formats, loaded into one PostgreSQL table and aggregated to daily values
- The raw files are not included in this repository because of their size. To re-run the pipeline, place them in `data/raw/`.

## Method
1. **Ingestion:** a parser for the different CSV layouts that loads all files into PostgreSQL (`ingest_aqi_data.py`, `db_utils.py`)
2. **Daily dataset:** a SQL view of daily station means (`prepare_db.py`) and data-completeness checks
3. **Analysis** (`analysis_logic.py`, `analyze_aqi.py`): spatial inequality, persistence, seasonality, rank stability, extreme events, diurnal cycle, completeness, cross-station correlation and long-term trend (Mann-Kendall test)
4. **Outputs:** charts, result tables and a short summary (`Delhi_AQI_Project/outputs/`)

## Results

| Measure | Result |
|---|---|
| Spatial coefficient of variation across stations | 0.52 |
| Highest station mean AQI | ~260 (Anand Vihar) |
| Year-to-year Spearman rank correlation of stations | 0.69 |
| Share of "Severe" days (AQI ≥ 400): network average / highest station | 6.3% / 14.5% |
| Mean correlation between stations | 0.90 |
| Mann-Kendall trend test, 2017–2023 | p = 0.74 (no significant linear trend) |

In short: the same areas stay the most polluted from year to year, winter months are much worse than the monsoon, and stations across the city move closely together.

![Seasonality](Delhi_AQI_Project/outputs/plots/analysis3_seasonality.png)

## Limitations
- AQI is a composite index, so trends in individual pollutants (for example PM2.5) may differ.
- The data is not adjusted for weather.
- Some outer areas of the city have fewer stations.

## Repository contents
- `Delhi_AQI_Project/`: Python code and methodology notes (`PROJECT_WALKTHROUGH.md`)
- `Delhi_AQI_Project/outputs/`: plots, tables and summary
- `docs/`: thesis presentation

## How to run
Copy `.env.example` to `.env`, add your own PostgreSQL details, then run:

    pip install -r requirements.txt
    python Delhi_AQI_Project/create_db.py
    python Delhi_AQI_Project/ingest_aqi_data.py
    python Delhi_AQI_Project/prepare_db.py
    python Delhi_AQI_Project/analyze_aqi.py

**Tools:** Python, pandas, SQLAlchemy, PostgreSQL, SciPy, Matplotlib, Seaborn
