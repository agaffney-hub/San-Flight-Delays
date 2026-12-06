-- SAN flights database: Amazon S3 + Athena 
-- S3 root URL: s3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/

-- Overview of layers:
-- 1: Raw layer: monthly BTS on-time data, FAA aircraft data, NOAA weather data
-- 2: Clean layer: flights, weather, flight-aircraft join
-- 3: final layer: flights_masterV1 (with lookup values)

CREATE DATABASE IF NOT EXISTS san_flights;


-- ---------------------------------------------------------------------
-- Raw layer: every column as STRING to eliminate parsing errors
-- ---------------------------------------------------------------------

CREATE EXTERNAL TABLE san_flights.raw_flights (
    year                   STRING,
    quarter                STRING,
    month                  STRING,
    day_of_month           STRING,
    day_of_week            STRING,
    fl_date                STRING,
    op_unique_carrier      STRING,
    op_carrier_airline_id  STRING,
    tail_num               STRING,
    op_carrier_fl_num      STRING,
    origin_airport_id      STRING,
    origin                 STRING,
    dest_airport_id        STRING,
    dest                   STRING,
    crs_dep_time           STRING,
    dep_time               STRING,
    dep_delay              STRING,
    dep_del15              STRING,
    -- remaining columns: arrivals, cancellation, diversion, distance, delay causes
    late_aircraft_delay    STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES ('separatorChar' = ',', 'quoteChar' = '"')
LOCATION 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/1_raw_data/bts_on_time/monthly_flights/'
TBLPROPERTIES ('skip.header.line.count' = '1');


-- Same shape for all 18 lookup folders files
CREATE EXTERNAL TABLE san_flights.l_unique_carriers (
    code         STRING,
    description  STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/1_raw_data/bts_on_time/Lookup_Files/Unique_Carrier_Code/'
TBLPROPERTIES ('skip.header.line.count' = '1');


-- One row count per source file. Caught the Jan 2025 file that was a
-- re-download of Dec 2024 (identical 109,318 rows).
SELECT
    "$path"       AS file_name,
    COUNT(*)      AS row_count,
    MIN(fl_date)  AS first_date,
    MAX(fl_date)  AS last_date
FROM san_flights.raw_flights
GROUP BY "$path"
ORDER BY file_name;


-- ---------------------------------------------------------------------
-- Clean layer
-- ---------------------------------------------------------------------

-- Each BTS row is one leg, so a SAN departure and a SAN arrival are
-- separate rows; direction keeps them from being double counted.
CREATE TABLE san_flights.flights
WITH (
    format              = 'PARQUET',
    parquet_compression = 'SNAPPY',
    external_location   = 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/2_clean_data/flights/',
    partitioned_by      = ARRAY['yr']
) AS
SELECT
    TRY_CAST(fl_date AS DATE)                      AS flight_date,  -- adjust parse to the file's date format
    TRY_CAST(NULLIF(month, '') AS INTEGER)         AS month,
    op_unique_carrier                              AS carrier,
    NULLIF(tail_num, '')                           AS tail_num,
    origin,
    dest,
    CASE WHEN origin = 'SAN' THEN 'departure' ELSE 'arrival' END AS direction,
    CASE WHEN origin = 'SAN' THEN dest ELSE origin END           AS other_airport,
    TRY_CAST(NULLIF(crs_dep_time, '') AS INTEGER)  AS crs_dep_time,
    TRY_CAST(NULLIF(dep_delay, '') AS DOUBLE)      AS dep_delay,
    TRY_CAST(NULLIF(dep_del15, '') AS DOUBLE)      AS dep_del15,
    -- remaining columns
    TRY_CAST(year AS INTEGER)                      AS yr            -- partition key must be last
FROM san_flights.raw_flights
WHERE origin = 'SAN'
   OR dest = 'SAN';


-- wdir, wpgt and tsun are entirely empty for SAN; kept for schema parity.
CREATE TABLE san_flights.weather_daily
WITH (
    format            = 'PARQUET',
    external_location = 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/2_clean_data/weather_daily/'
) AS
SELECT
    TRY_CAST(date AS DATE)                AS weather_date,
    TRY_CAST(NULLIF(tavg, '') AS DOUBLE)  AS tavg,
    TRY_CAST(NULLIF(tmin, '') AS DOUBLE)  AS tmin,
    TRY_CAST(NULLIF(tmax, '') AS DOUBLE)  AS tmax,
    TRY_CAST(NULLIF(prcp, '') AS DOUBLE)  AS prcp,
    TRY_CAST(NULLIF(wspd, '') AS DOUBLE)  AS wspd,
    TRY_CAST(NULLIF(pres, '') AS DOUBLE)  AS pres
    -- remaining columns: snow, wdir, wpgt, tsun
FROM san_flights.raw_weather;


-- The FAA reissues N-numbers (83,603 appear in both MASTER and DEREG), so a
-- plain tail-number join assigns the wrong airframe. Match on who held the
-- registration on the flight date; on ties, take the earliest deregistration.
CREATE TABLE san_flights.flight_aircraft
WITH (
    format            = 'PARQUET',
    external_location = 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/2_clean_data/flight_aircraft/'
) AS
WITH tail_dates AS (
    SELECT DISTINCT
        tail_num,
        flight_date
    FROM san_flights.flights
    WHERE tail_num IS NOT NULL
),

candidates AS (
    SELECT
        td.tail_num,
        td.flight_date,
        ac.*,
        ROW_NUMBER() OVER (
            PARTITION BY td.tail_num, td.flight_date
            ORDER BY ac.cancel_date ASC NULLS LAST
        ) AS rn
    FROM tail_dates AS td
    INNER JOIN san_flights.faa_aircraft_all AS ac  -- current + deregistered
        ON  td.tail_num = 'N' || ac.n_number      -- BTS includes the N prefix, FAA does not
        AND ac.year_built <= YEAR(td.flight_date)
        AND (ac.cancel_date IS NULL OR ac.cancel_date >= td.flight_date)
)

SELECT *
FROM candidates
WHERE rn = 1;


-- ---------------------------------------------------------------------
-- Relationships (Athena enforces no keys; joins and checks stand in)
-- ---------------------------------------------------------------------

CREATE OR REPLACE VIEW san_flights.flights_eda AS
SELECT
    f.*,
    w.tavg,
    w.tmin,
    w.tmax,
    w.prcp,
    w.wspd,
    w.pres
FROM san_flights.flights AS f
LEFT JOIN san_flights.weather_daily AS w
    ON f.flight_date = w.weather_date;


SELECT
    f.carrier,
    car.description  AS carrier_name,
    f.cancellation_code,
    cxl.description  AS cancellation_reason
FROM san_flights.flights AS f
LEFT JOIN san_flights.l_unique_carriers AS car
    ON f.carrier = car.code
LEFT JOIN san_flights.l_cancellation AS cxl
    ON f.cancellation_code = cxl.code;


-- Expect zero rows.
SELECT
    flight_date,
    carrier,
    flight_num,
    origin,
    dest,
    COUNT(*) AS n
FROM san_flights.flights
GROUP BY
    flight_date,
    carrier,
    flight_num,
    origin,
    dest
HAVING COUNT(*) > 1;


-- ---------------------------------------------------------------------
-- Master file snapshot.
-- ---------------------------------------------------------------------

CREATE TABLE san_flights.flights_masterV1
WITH (
    format              = 'PARQUET',
    parquet_compression = 'SNAPPY',
    external_location   = 's3://bda-capstone-sdcrew-2026/bda-flight-capstone-sdcrew-2026/3_handoff/flights_masterV1/'
) AS
SELECT
    flight_date, yr, quarter, month, month_name,
    day_of_month, day_of_week, day_of_week_name,

    carrier, carrier_name, airline_id, airline_name,
    tail_num, flight_num,

    origin_airport_id, origin, origin_airport_name,
    dest_airport_id, dest, dest_airport_name,
    direction,
    other_airport, other_airport_name, other_airport_city, other_airport_state,
    scheduled_hour_at_san,

    crs_dep_time, dep_time, dep_time_blk, dep_time_block_desc,
    dep_delay, dep_delay_new, dep_del15, taxi_out, wheels_off,

    crs_arr_time, arr_time, arr_time_blk, arr_time_block_desc,
    arr_delay, arr_delay_new, arr_del15, wheels_on, taxi_in,

    cancelled, cancellation_code, cancellation_reason, diverted,
    crs_elapsed_time, actual_elapsed_time, air_time,
    distance, distance_group, distance_group_desc,

    carrier_delay, weather_delay, nas_delay, security_delay, late_aircraft_delay,

    tavg, tmin, tmax, prcp, snow, wdir, wspd, wpgt, pres, tsun,

    aircraft_manufacturer, aircraft_family, aircraft_model, body_type, seats,
    num_engines, engine_type, engine_thrust_lbs, aircraft_year_built, aircraft_source
FROM san_flights.flights_handoff_withlookupvalues_20261114;


-- Athena lowercases identifiers, hence flights_masterv1.
SELECT *
FROM san_flights.flights_masterv1
ORDER BY
    flight_date,
    direction,
    crs_dep_time;