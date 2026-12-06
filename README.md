# Ambient Air Quality Modelling and Analytics

**Undergraduate thesis** · Department of Civil Engineering, BITS Pilani · Dec 2025 – May 2026 · Supervisor: Prof. Anupam Singhal

A study of long-term trends, seasonality and variability in Delhi's air quality, based on **1.72 million hourly readings from 38 monitoring stations (2017–2023)**.

📊 **Presentation:** [PowerPoint](docs/Delhi_AQI_Thesis_Presentation.pptx) · [PDF](docs/Delhi_AQI_Thesis_Presentation.pdf)
📄 **Detailed methodology:** [docs/methodology.md](docs/methodology.md)

---

## Project summary

| | |
|---|---|
| **Question** | Where is air pollution in Delhi worst, how stable is that pattern over time, how strong is the seasonal effect, and is there a long-term trend? |
| **Data** | 1,725,370 hourly AQI records · 38 stations (CPCB, DPCC, IMD, IITM) · 2017–2023 |
| **Approach** | Load station CSVs into PostgreSQL → build a daily dataset with SQL → run nine statistical analyses in Python |
| **Tools** | Python (pandas, SciPy, Matplotlib, Seaborn), PostgreSQL, SQLAlchemy |

## Key results

| Measure | Result |
|---|---|
| Spatial coefficient of variation across stations | 0.52 |
| Highest station mean AQI | ~260 (Anand Vihar) |
| Year-to-year Spearman rank correlation of stations | 0.69 |
| "Severe" days (AQI ≥ 400): network average / highest station | 6.3% / 14.5% |
| Mean correlation between stations | 0.90 |
| Mann-Kendall trend test, 2017–2023 | p = 0.74 (no significant linear trend) |

The same areas stay the most polluted every year, winter months are much worse than the monsoon, and stations across the city move closely together.

<p align="center">
  <img src="outputs/plots/analysis3_seasonality.png" width="48%">
  <img src="outputs/plots/analysis1_spatial.png" width="48%">
</p>

## Repository structure

```
├── src/
│   ├── create_db.py            # creates the PostgreSQL database
│   ├── db_utils.py             # database connection helper
│   ├── ingest_aqi_data.py      # loads the station CSV files into PostgreSQL
│   ├── prepare_db.py           # builds the daily view (see sql/)
│   ├── analysis_logic.py       # the nine analyses
│   ├── plotting.py             # chart helpers
│   ├── analyze_aqi.py          # runs all analyses and writes outputs/
│   ├── advanced_statistics.py  # Mann-Kendall trend test and rank statistics
│   └── ppt_utils.py            # slide helpers for the results deck
├── sql/daily_view.sql          # hourly → daily aggregation
├── outputs/
│   ├── plots/                  # 10 charts
│   ├── tables/                 # result tables (CSV)
│   └── reports/                # summary and metrics
├── docs/                       # presentation and methodology
├── requirements.txt
└── .env.example                # database settings template
```

## How to run

The raw station files are not included because of their size. Place them in `data/raw/`, copy `.env.example` to `.env` with your own PostgreSQL details, then run:

```bash
pip install -r requirements.txt
python src/create_db.py
python src/ingest_aqi_data.py
python src/prepare_db.py
python src/analyze_aqi.py
```

## Limitations
- AQI is a composite index, so individual pollutants (for example PM2.5) may show different trends.
- The data is not adjusted for weather.
- Some outer parts of the city have fewer monitoring stations.
