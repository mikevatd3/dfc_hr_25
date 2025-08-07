/* This is saved as lc_type_flags_20250807.csv */
SELECT 
    parcel_id, 
    COUNT(*) FILTER (WHERE document_type = 'CON') AS con,
    COUNT(*) FILTER (WHERE document_type =  'IC') AS ic,
    COUNT(*) FILTER (WHERE document_type = 'ICT') AS ict,
    COUNT(*) FILTER (WHERE document_type = 'WOE') AS woe,
    COUNT(*) FILTER (WHERE document_type = 'WOR') AS wor,
    COUNT(*) FILTER (WHERE document_type = 'ALC') AS alc,
    COUNT(*) FILTER (WHERE document_type =  'LC') AS lc,
    COUNT(*) FILTER (WHERE document_type = 'LCM') AS lcm
FROM rod.lc_parcel_transactions
GROUP BY 1;
