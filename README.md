# 2017 Car-Sharing Demand & Weather Analysis Report

## 1. Data Architecture & Preparation Notes
Normalized Tables: Data was organized across `carsharing_df` (demand, wind speed, humidity, and foreign keys), `time` (`timestamp`, `hour`, `weekday name`, `month name`, `season`), `temperature` (`temp_category`), and `weather` (`weather`), joined via `id`, `temp_code`, and `weather_code`.
Query Conventions:Because `timestamp` is stored as text, queries filter for 2017 using `LIKE '2017%'`. Backticks are used around `` `weekday name` `` and `` `month name` `` due to spaces in their column names.
Dataset Observation:Seasons in the `time` table follow the dataset's labels rather than standard calendar seasons (for example, January appears under `spring` and July under `fall`).


## 2. Findings for Questions (a)–(e)

### (a) Highest Demand in 2017
Peak Demand: `6.458338283`
Timestamp: `2017-06-15 17:00:00` (June 15, 2017 at 5:00 PM)

### (b) Highest & Lowest Average Demand by Weekday, Month, and Season (2017)

| Rank | Weekday | Month | Season | Average Demand |
| :--- | :--- | :--- | :--- | :--- |
| Highest | Sunday | July | fall | `4.997135078819442` |
| Lowest | Monday | January | spring | `3.038986475...` |

### (c) Hourly Average Demand for Sunday & Monday (2017)
Sunday: Demand peaks in the afternoon, led by Hour 15 (3:00 PM) at `5.5618`, followed by Hour 14 (`5.5264`) and Hour 13 (`5.5099`).
Monday: Demand peaks around midday to early afternoon, led by Hour 13 (1:00 PM) at `5.6515`, followed by Hour 12 (`5.6164`) and Hour 14 (`5.5557`).

### (d) 2017 Weather Conditions & Demand by Temperature Category
Overall Temperature in 2017:The year was predominantly Mild (`2,666` records), followed by Hot (`2,241` records) and Cold (`376` records).
Most Prevalent Weather Condition:Clear or partly cloudy (`3,493` occurrences), ahead of Mist (`1,333`) and Light snow or rain (`457`).
Average Demand by Temperature Category (Highest to Lowest):
  1. Hot: `4.800315747020894`
  2. Mild: `4.021030469532275`
  3. Cold: `3.17852450577553`
Monthly Wind Speed & Humidity: Generated via separate monthly summary tables (`(d3)` and `(d4)`) across all 12 months of 2017—for example, monthly average wind speed ranged from `11.8307` in June to `15.9677` in March (with a peak of `52` in February), while monthly average humidity ranged from `53.3002` in February to `71.5785` in May.

### (e) Deep Dive: Highest-Demand Month in 2017 (July)
Top Month Confirmation:July recorded the highest overall monthly average demand in 2017 at `4.809695485188762` (above June at `4.7151` and August at `4.6365`).
Temperature & Demand in July: Primarily Hot (`438` records, average demand `4.8097`), with `7` Mild records (`4.8081`) and no Cold records.
Prevalent Weather in July:Clear or partly cloudy (`379` occurrences), followed by Mist (`54`) and Light snow or rain (`12`).
Wind Speed & Humidity in July:
  Wind Speed: Average `12.0225`, Max `57`, Min `0`.
  Humidity: Average `60.5`, Max `94`, Min `25`.
  * **Project Tables Folder:** Access all four normalized tables (`carsharing_df`, `temperature`, `time`, and `weather`) in [CarSharing 2017 Project Tables on Google Drive](https://drive.google.com/drive/folders/1iY6HFqI8Gd_Hg8xHL1rQuPpxVyuoz70-?usp=sharing).
