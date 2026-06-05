-- ====================================================================
-- PHASE 1: ADVANCED READ-ONLY DATA PROFILING & QUALITY HYGIENE
-- ====================================================================

-- 1. High-Level Record Volume & Integrity Benchmarks
SELECT 
    COUNT(*) AS total_raw_records,
    COUNT(DISTINCT booking_id) AS unique_booking_ids
FROM ola_bookings;


-- 2. Complete Row Duplicate Analysis
-- Checks if there are any completely identical cloned rows across the dataset
SELECT *, COUNT(*) AS duplicate_occurrence_count
FROM ola_bookings
GROUP BY 
    date, time, booking_id, booking_status, customer_id, vehicle_type, 
    pickup_location, drop_location, v_tat, c_tat, canceled_rides_by_customer, 
    canceled_rides_by_driver, incomplete_rides, incomplete_rides_reason, 
    booking_value, payment_method, ride_distance, driver_ratings, customer_rating
HAVING COUNT(*) > 1;


-- 3. Dirty Data Check: Leading and Trailing Whitespace Anomalies
-- Returns the count of rows where hidden spaces exist at the front or back of text strings
SELECT 
    COUNT(*) FILTER (WHERE LENGTH(booking_id) != LENGTH(TRIM(booking_id))) AS dirty_booking_ids,
    COUNT(*) FILTER (WHERE LENGTH(booking_status) != LENGTH(TRIM(booking_status))) AS dirty_statuses,
    COUNT(*) FILTER (WHERE LENGTH(vehicle_type) != LENGTH(TRIM(vehicle_type))) AS dirty_vehicle_types,
    COUNT(*) FILTER (WHERE LENGTH(payment_method) != LENGTH(TRIM(payment_method))) AS dirty_payment_methods
FROM ola_bookings;


-- 4. Text Case Consistency & Structural Profiling
-- Helps verify if the database has mixed casing issues (e.g., 'Success' vs 'success')
SELECT DISTINCT booking_status FROM ola_bookings;
SELECT DISTINCT vehicle_type FROM ola_bookings;
SELECT DISTINCT payment_method FROM ola_bookings;


-- 5. Outlier & Cardinality Analysis on Quantitative Columns
SELECT 
    MIN(booking_value) AS min_fare, 
    MAX(booking_value) AS max_fare, 
    AVG(booking_value) AS avg_raw_fare,
    MIN(ride_distance) AS min_dist, 
    MAX(ride_distance) AS max_dist,
    COUNT(*) FILTER (WHERE booking_value < 0) AS negative_fare_anomalies,
    COUNT(*) FILTER (WHERE ride_distance <= 0 AND booking_status = 'Success') AS zero_distance_success_anomalies
FROM ola_bookings;