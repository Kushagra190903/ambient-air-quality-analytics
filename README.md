# Delhi Air Quality: Structural Analysis of 1.72M Hourly Readings (2017–2023)

*Undergraduate thesis · Department of Civil Engineering, BITS Pilani · Dec 2025 – May 2026*

## The question
Delhi's air quality is measured hourly at dozens of stations, but the city-wide picture is hard to see. **Where is pollution worst, does that change from year to year, how much is driven by season, and is it improving?** The answers decide whether pollution control should be planned zone by zone or for the whole region.

## Data
- **1,725,370 hourly AQI records** from **38 monitoring stations** (CPCB, DPCC, IMD and IITM networks), 2017–2023
- Raw per-station CSV files in different formats, loaded into one PostgreSQL table and aggregated to daily values
- Core stations have **more than 90% daily coverage**, so the long-term analysis rests on complete data
- Raw files are not stored here because of their size. They are the station-wise "AQI Data 2017–2023" CSV exports for Delhi; place them in `data/raw/` to re-run the pipeline.

## Approach
1. **Ingestion:** a parser that handles the different CSV layouts and loads every file into PostgreSQL (`ingest_aqi_data.py`, `db_utils.py`)
2. **Daily dataset:** a SQL view that turns hourly readings into daily station means (`prepare_db.py`), plus data-completeness checks
3. **Nine structural analyses** (`analysis_logic.py`, `analyze_aqi.py`): spatial inequality, persistence, seasonality, rank stability, extreme events, daily cycle, completeness, city-wide synchronisation and long-term trend
4. **Reporting:** charts, result tables, an executive summary and a slide deck generated automatically in Python (`generate_final_valid_ppt.py`)

## Key findings

| Metric | Result | What it means |
|---|---|---|
| Spatial coefficient of variation | **0.52** | Pollution exposure depends heavily on where you live |
| Worst station (mean AQI) | **~260, Anand Vihar** | Some hotspots stay high all the time |
| Year-on-year Spearman rank correlation | **0.69** | The same areas stay the dirtiest every year, so the sources are structural |
| "Severe" days (AQI ≥ 400), worst station | **14.5%** (network average 6.3%) | Extreme days cluster in a few places |
| Mean correlation between stations | **0.90** | The whole city behaves as a single airshed |
| Mann-Kendall trend test | **p = 0.74** | No significant linear trend over 2017–2023 |

![Seasonal regimes](Delhi_AQI_Project/outputs/plots/analysis3_seasonality.png)

![City-wide synchronisation](Delhi_AQI_Project/outputs/plots/analysis8_sync.png)

## Recommendation
With stations moving together this closely and winter weather driving the peaks, measures at single stations or neighbourhoods are unlikely to show measurable gains. Controls should be planned for the whole airshed and timed around the winter season.

## Limitations & next steps
- AQI is a composite index, so a trend in one pollutant (e.g. PM2.5) could be hidden. Next step: repeat the trend test on PM2.5 alone.
- The data is not weather-adjusted. Next step: regress AQI on meteorology (Random Forest or GAM) to separate the emissions signal from the weather signal.
- The western and northern outskirts have fewer sensors.

## Repository contents
- `Delhi_AQI_Project/`: Python source code
- `Delhi_AQI_Project/outputs/plots/`: 10 figures
- `Delhi_AQI_Project/outputs/tables/`: result tables (CSV)
- `Delhi_AQI_Project/outputs/reports/`: executive summary and metrics
- `Delhi_AQI_Project/PROJECT_WALKTHROUGH.md`: full methodology
- `docs/Delhi_AQI_Thesis_Presentation.pdf`: thesis presentation (21 slides)

## Reproduce
Copy `.env.example` to `.env` and fill in your own PostgreSQL details, then run:

    pip install -r requirements.txt
    python Delhi_AQI_Project/create_db.py
    python Delhi_AQI_Project/ingest_aqi_data.py
    python Delhi_AQI_Project/prepare_db.py
    python Delhi_AQI_Project/analyze_aqi.py

**Tools:** Python · pandas · SQLAlchemy · PostgreSQL · SciPy · Matplotlib · Seaborn · python-pptx
