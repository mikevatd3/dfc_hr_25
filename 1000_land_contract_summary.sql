/* This is saved as land_contract_summary_202250708.csv */

WITH grantors AS (
    SELECT *
    FROM rod.parties
    WHERE grantor_grantee = 'R'
),

grantees AS (
    SELECT *
    FROM rod.parties
    WHERE grantor_grantee = 'E'
),

property_summary AS (
    SELECT fst.*, pc.count AS properties_in_transaction
    FROM (
        SELECT instrument_no, COUNT(*)
        FROM rod.properties
        GROUP BY instrument_no
    ) pc
    INNER JOIN (
        SELECT ROW_NUMBER() OVER(PARTITION BY instrument_no) AS rn, *
        FROM rod.properties
    ) fst
        ON pc.instrument_no = fst.instrument_no
    WHERE fst.rn = 1
)

SELECT
    d.date_received,
    d.instrument_no,
    d.document_type,
    d.consideration,
    gr.combined_name AS grantor,
    ge.combined_name AS grantee,
    ps.parcel_id AS first_parcel_id,
    ps.street_no || ' ' || ps.street_name || ' ' || ps.municipality as first_addr,
    ps.properties_in_transaction
FROM rod.documents AS d
INNER JOIN grantors AS gr
    ON d.instrument_no = gr.instrument_no
INNER JOIN grantees AS ge
    ON d.instrument_no = ge.instrument_no
INNER JOIN property_summary AS ps
    ON d.instrument_no = ps.instrument_no
WHERE
    document_type IN ('ALC', 'IC', 'LC', 'LCM')
    AND consideration > 0
ORDER BY date_received, instrument_no;
