DROP VIEW IF EXISTS rod.first_grantees;
CREATE MATERIALIZED VIEW rod.first_grantees AS
SELECT
    instrument_no,
    combined_name
FROM (
    SELECT
        ROW_NUMBER() OVER (PARTITION BY instrument_no ORDER BY combined_name),
        *
    FROM rod.parties
    WHERE grantor_grantee = 'E'
) numbered
WHERE row_number = 1;
