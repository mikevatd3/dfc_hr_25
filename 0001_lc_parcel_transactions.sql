DROP VIEW IF EXISTS rod.lc_parcel_transactions CASCADE;
CREATE VIEW rod.lc_parcel_transactions AS
SELECT *
FROM rod.parcel_transactions
WHERE
    document_type IN (
        'CON', 'IC', 'ICT', -- 'ORD', skipping this for now
        'WOE', 'WOR', 'ALC', 'LC', 'LCM'
    );
