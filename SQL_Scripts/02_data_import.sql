-- ====================================================================
-- STEP 2: BULK REGISTRATION & DATA INGESTION PIPELINE (ETL)
-- ====================================================================

-- Execute rapid bulk data stream copy from localized flat file path
-- (Replace placeholder with your exact localized directory path string)
COPY ola_bookings 
FROM 'C:/your_project_directory_path/Bookings.csv' 
WITH (FORMAT CSV, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- Immediate volume confirmation assertion check
SELECT COUNT(*) AS total_records_successfully_ingested FROM ola_bookings;