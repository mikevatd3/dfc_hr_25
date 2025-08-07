/*
    This is output as lc_most_recent_doctype_20250807.csv
*/
SELECT
    instrument_no, 
    date_received, 
    parcel_id, 
    consideration, 
    document_type, 
    parcel_count, 
    address            
FROM (
    SELECT ROW_NUMBER() OVER (PARTITION BY parcel_id ORDER BY date_received DESC), *
    FROM rod.parcel_transactions
) n
WHERE row_number = 1
AND document_type IN (
        'CON', 'IC', 'ICT', -- 'ORD', skipping this for now
        'WOE', 'WOR', 'ALC', 'LC', 'LCM'
    );
