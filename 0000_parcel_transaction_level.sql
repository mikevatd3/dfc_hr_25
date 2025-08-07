/*
Depends on the wc_rod_etl https://github.com/mikevatd3/wc_rod_etl
at commit c59ac28
*/

DROP VIEW IF EXISTS rod.parcel_transactions CASCADE;
CREATE VIEW rod.parcel_transactions AS
WITH distinct_addresses AS (
    SELECT DISTINCT
        instrument_no,
        parcel_id,
        street_no,
        street_name
    FROM rod.properties
    WHERE
        street_no <> ''
        AND street_name <> ''
),
parcel_counts AS (
    SELECT
        instrument_no,
        COUNT(*) AS parcel_count
    FROM distinct_addresses
    GROUP BY instrument_no
)
SELECT
    docs.instrument_no,
    docs.date_received,
    prop.parcel_id,
    docs.consideration,
    docs.document_type,
    parcel_count,
    prop.street_no || ' ' || prop.street_name AS address
FROM rod.documents AS docs
INNER JOIN parcel_counts AS pc
    ON docs.instrument_no = pc.instrument_no
INNER JOIN rod.properties AS prop
    ON docs.instrument_no = prop.instrument_no
WHERE parcel_id <> ''
    AND parcel_id <> '01/000000'
    AND prop.municipality = 'DETROIT'
ORDER BY parcel_id, instrument_no, date_received::DATE;
