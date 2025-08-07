/*
    This is output as lc_transaction_progression_20250807.csv
*/
SELECT
    parcel_id,
    address,
    first_no,
    first_date,
    first_dollars,
    fr.combined_name AS first_grantor,
    fe.combined_name AS first_grantee,
    second_no,
    second_date,
    second_dollars,
    second_type,
    sr.combined_name AS first_grantor,
    se.combined_name AS first_grantee
FROM (
    SELECT DISTINCT ON (a.instrument_no, b.instrument_no)
        ROW_NUMBER() OVER (PARTITION BY b.instrument_no ORDER BY a.date_received DESC),
        a.parcel_id,
        a.address,
        a.instrument_no AS first_no,
        a.date_received AS first_date,
        a.consideration AS first_dollars,
        a.document_type AS first_type,
        b.instrument_no AS second_no,
        b.date_received AS second_date,
        b.consideration AS second_dollars,
        b.document_type AS second_type
    FROM rod.parcel_transactions AS a
    INNER JOIN rod.lc_parcel_transactions AS b
        ON a.parcel_id = b.parcel_id
    WHERE a.date_received < b.date_received
) n
JOIN rod.first_grantors fr
    ON fr.instrument_no = n.first_no
JOIN rod.first_grantees fe
    ON fe.instrument_no = n.first_no
JOIN rod.first_grantors sr
    ON sr.instrument_no = n.second_no
JOIN rod.first_grantees se
    ON se.instrument_no = n.second_no
WHERE row_number = 1
ORDER BY second_date;
