-- Daily station-level AQI view built from the raw hourly table
CREATE OR REPLACE VIEW delhi_aqi_daily AS
SELECT
    station_name,
    DATE(measurement_period) AS day,
    AVG(aqi_value)           AS daily_aqi,
    COUNT(*)                 AS observations
FROM city_stats_aqi_raw
GROUP BY station_name, DATE(measurement_period);
