-- ============================================================================
-- SIWES Car-Sharing Dataset Analysis (2017)
-- Database: carsharing
-- Tables: carsharing_df (c), time (t), temperature (temp), weather (w)
-- Notes:
--    `timestamp` is stored as TEXT, so `LIKE '2017%'` filters for year 2017.
--    Column names with spaces in `time` (`weekday name`, `month name`) use backticks.
-- ============================================================================

USE carsharing;

-- ----------------------------------------------------------------------------
-- Question (a): Highest demand rate and exact timestamp in 2017
-- Joins `carsharing_df` and `time` on `id`, filters for 2017, sorts demand
-- descending, and limits to 1 row to get the peak timestamp.
-- ----------------------------------------------------------------------------
SELECT
    t.timestamp,
    c.demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
ORDER BY c.demand DESC
LIMIT 1;

-- ----------------------------------------------------------------------------
-- Question (b): Highest and lowest average demand by weekday, month, and
-- season throughout 2017 (shown together in one table)
-- Groups 2017 records by weekday name, month name, and season, computes
-- AVG(c.demand), and uses UNION ALL to combine the top 1 and bottom 1 rows.
-- ----------------------------------------------------------------------------
(
    SELECT
        'Highest' AS demand_rank,
        t.`weekday name`,
        t.`month name`,
        t.season,
        AVG(c.demand) AS avg_demand
    FROM carsharing_df c
    JOIN time t
        ON c.id = t.id
    WHERE t.timestamp LIKE '2017%'
    GROUP BY
        t.`weekday name`,
        t.`month name`,
        t.season
    ORDER BY avg_demand DESC
    LIMIT 1
)
UNION ALL
(
    SELECT
        'Lowest' AS demand_rank,
        t.`weekday name`,
        t.`month name`,
        t.season,
        AVG(c.demand) AS avg_demand
    FROM carsharing_df c
    JOIN time t
        ON c.id = t.id
    WHERE t.timestamp LIKE '2017%'
    GROUP BY
        t.`weekday name`,
        t.`month name`,
        t.season
    ORDER BY avg_demand ASC
    LIMIT 1
);

-- ----------------------------------------------------------------------------
-- Question (c): Hourly average demand for the selected weekdays (Sunday &
-- Monday) throughout 2017, sorted descending by average demand
-- ----------------------------------------------------------------------------

-- (c1) Sunday hourly average demand in 2017 (highest to lowest)
SELECT
    t.hour,
    AVG(c.demand) AS avg_demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
  AND t.`weekday name` = 'Sunday'
GROUP BY t.hour
ORDER BY avg_demand DESC;

-- (c2) Monday hourly average demand in 2017 (highest to lowest)
SELECT
    t.hour,
    AVG(c.demand) AS avg_demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
  AND t.`weekday name` = 'Monday'
GROUP BY t.hour
ORDER BY avg_demand DESC;

-- ----------------------------------------------------------------------------
-- Question (d): 2017 Weather overview, most prevalent weather condition,
-- monthly wind speed & humidity tables, and average demand by temp category
-- ----------------------------------------------------------------------------

-- (d1) Record count by temperature category (Cold, Mild, Hot) in 2017
-- Shows whether 2017 was mostly cold, mild, or hot.
SELECT
    temp.temp_category,
    COUNT(*) AS record_count
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
JOIN temperature temp
    ON c.temp_code = temp.temp_code
WHERE t.timestamp LIKE '2017%'
GROUP BY temp.temp_category
ORDER BY record_count DESC;

-- (d2) Most prevalent weather condition in 2017
-- Joins `weather` on `weather_code` and counts occurrences per condition.
SELECT
    w.weather,
    COUNT(*) AS occurrence_count
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
JOIN weather w
    ON c.weather_code = w.weather_code
WHERE t.timestamp LIKE '2017%'
GROUP BY w.weather
ORDER BY occurrence_count DESC;

-- (d3) Monthly wind speed summary (average, highest, lowest) in 2017
SELECT
    t.`month name`,
    AVG(c.windspeed) AS avg_windspeed,
    MAX(c.windspeed) AS max_windspeed,
    MIN(c.windspeed) AS min_windspeed
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
GROUP BY t.`month name`;

-- (d4) Monthly humidity summary (average, highest, lowest) in 2017
SELECT
    t.`month name`,
    AVG(c.humidity) AS avg_humidity,
    MAX(c.humidity) AS max_humidity,
    MIN(c.humidity) AS min_humidity
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
GROUP BY t.`month name`;

-- (d5) Average demand by temperature category (Cold, Mild, Hot) in 2017,
-- sorted descending by average demand
SELECT
    temp.temp_category,
    AVG(c.demand) AS avg_demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
JOIN temperature temp
    ON c.temp_code = temp.temp_code
WHERE t.timestamp LIKE '2017%'
GROUP BY temp.temp_category
ORDER BY avg_demand DESC;

-- ----------------------------------------------------------------------------
-- Question (e): Same weather & demand breakdown as (d) for the month with
-- the highest average demand in 2017 (July)
-- ----------------------------------------------------------------------------

-- (e0) Overall monthly average demand in 2017 (confirms July is #1)
SELECT
    t.`month name`,
    AVG(c.demand) AS avg_demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
GROUP BY t.`month name`
ORDER BY avg_demand DESC;

-- (e1) July 2017 record count and average demand by temperature category
SELECT
    t.`month name`,
    temp.temp_category,
    COUNT(*) AS record_count,
    AVG(c.demand) AS avg_demand
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
JOIN temperature temp
    ON c.temp_code = temp.temp_code
WHERE t.timestamp LIKE '2017%'
  AND t.`month name` = 'July'
GROUP BY
    t.`month name`,
    temp.temp_category
ORDER BY avg_demand DESC;

-- (e2) July 2017 weather condition counts
SELECT
    t.`month name`,
    w.weather,
    COUNT(*) AS occurrence_count
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
JOIN weather w
    ON c.weather_code = w.weather_code
WHERE t.timestamp LIKE '2017%'
  AND t.`month name` = 'July'
GROUP BY
    t.`month name`,
    w.weather
ORDER BY occurrence_count DESC;

-- (e3) July 2017 wind speed and humidity summary (average, highest, lowest)
SELECT
    t.`month name`,
    AVG(c.windspeed) AS avg_windspeed,
    MAX(c.windspeed) AS max_windspeed,
    MIN(c.windspeed) AS min_windspeed,
    AVG(c.humidity) AS avg_humidity,
    MAX(c.humidity) AS max_humidity,
    MIN(c.humidity) AS min_humidity
FROM carsharing_df c
JOIN time t
    ON c.id = t.id
WHERE t.timestamp LIKE '2017%'
  AND t.`month name` = 'July'
GROUP BY t.`month name`;
