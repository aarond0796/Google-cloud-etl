CREATE OR REPLACE TABLE `projecta-493711.Weather.weather_clean` AS
SELECT
  PARSE_TIMESTAMP('%Y-%m-%dT%H:%M', time) AS timestamp,
  temperature,
  humidity,
  "London" AS location
FROM `projecta-493711.Weather.weather_raw`;