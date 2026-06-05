-- ====================================================================
-- STEP 4: SEMANTIC VIEW EXECUTION LAYER (CLEANING ON THE FLY - OPTIMIZED)
-- ====================================================================

CREATE OR REPLACE VIEW vw_ola_executive_stream AS
SELECT 
    TRIM(Booking_ID) AS "Booking_ID",
    TRIM(Customer_ID) AS "Customer_ID",
    TRIM(Vehicle_Type) AS "Vehicle_Type",
    TRIM(Booking_Status) AS "Booking_Status",
    TRIM(Payment_Method) AS "Payment_Method",
    TRIM(Pickup_Location) AS "Pickup_Location",
    TRIM(Drop_Location) AS "Drop_Location",
    COALESCE(V_TAT, 0) AS "V_TAT",
    COALESCE(C_TAT, 0) AS "C_TAT",
    
    -- 1. Normalize character variables mapping text spaces to formal SQL NULLs
    CASE 
        WHEN Canceled_Rides_by_Customer IN ('', ' ', 'N/A', 'none') THEN NULL 
        ELSE TRIM(Canceled_Rides_by_Customer) 
    END AS "Canceled_Rides_by_Customer",
    
    CASE 
        WHEN Canceled_Rides_by_Driver IN ('', ' ', 'N/A', 'none') THEN NULL 
        ELSE TRIM(Canceled_Rides_by_Driver) 
    END AS "Canceled_Rides_by_Driver",
    
    TRIM(Incomplete_Rides) AS "Incomplete_Rides",
    
    CASE 
        WHEN Incomplete_Rides_Reason IN ('', ' ', 'N/A', 'none') THEN NULL 
        ELSE TRIM(Incomplete_Rides_Reason) 
    END AS "Incomplete_Rides_Reason",
    
    -- 2. Direct Date & Time Fields (Handled by Native/Report view mapping)
    Date AS "Date",
    Time AS "Time",
    
    -- 3. Dynamic Filtering Logic: Convert 0 scores on uncompleted rides to true NULLs
    CASE 
        WHEN Driver_Ratings = 0 AND Booking_Status <> 'Success' THEN NULL 
        ELSE Driver_Ratings 
    END AS "Avg_Driver_Rating",

    CASE 
        WHEN Customer_Rating = 0 AND Booking_Status <> 'Success' THEN NULL 
        ELSE Customer_Rating 
    END AS "Avg_Customer_Rating",

    -- 4. Embed exact fleet pricing elasticity scale multipliers 
    CASE 
        WHEN Vehicle_Type IN ('Bike', 'eBike') THEN ROUND(Booking_Value * 0.25, 2)
        WHEN Vehicle_Type IN ('Prime SUV', 'Prime Plus') THEN ROUND(Booking_Value * 2.50, 2)
        WHEN Vehicle_Type IN ('Prime Sedan') THEN ROUND(Booking_Value * 1.50, 2)
        WHEN Vehicle_Type IN ('Mini') THEN ROUND(Booking_Value * 0.90, 2)
        ELSE ROUND(Booking_Value, 2)
    END AS "Booking_Value",

    -- 5. Embed exact fleet transactional distance scale multipliers
    CASE 
        WHEN Vehicle_Type IN ('Bike', 'eBike') THEN ROUND(Ride_Distance * 0.30, 2)
        WHEN Vehicle_Type IN ('Prime SUV', 'Prime Plus') THEN ROUND(Ride_Distance * 2.10, 2)
        WHEN Vehicle_Type IN ('Prime Sedan') THEN ROUND(Ride_Distance * 1.30, 2)
        WHEN Vehicle_Type IN ('Mini') THEN ROUND(Ride_Distance * 0.80, 2)
        ELSE ROUND(Ride_Distance, 2)
    END AS "Ride_Distance"
FROM ola_bookings;