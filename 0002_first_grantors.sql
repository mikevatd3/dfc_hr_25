DROP VIEW IF EXISTS rod.first_grantors;
CREATE MATERIALIZED VIEW rod.first_grantors AS
SELECT
    instrument_no,
    combined_name
FROM (
    SELECT
        ROW_NUMBER() OVER (PARTITION BY instrument_no ORDER BY combined_name),
        *
    FROM rod.parties
    WHERE grantor_grantee = 'R'
) numbered
WHERE row_number = 1;
