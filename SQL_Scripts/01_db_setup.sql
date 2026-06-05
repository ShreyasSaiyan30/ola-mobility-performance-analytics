-- ====================================================================
-- STEP 1: DATABASE INITIALIZATION & RAW LAYER SCHEMA DDL
-- ====================================================================

-- 1. Create the dedicated relational database shell
-- CREATE DATABASE ola_mobility_db;

-- 2. Construct the primary data landing table shell
DROP TABLE IF EXISTS ola_bookings;

CREATE TABLE ola_bookings (
    Date VARCHAR(50),
    Time VARCHAR(50),
    Booking_ID VARCHAR(50),
    Booking_Status VARCHAR(50),
    Customer_ID VARCHAR(50),
    Vehicle_Type VARCHAR(50),
    Pickup_Location VARCHAR(100),
    Drop_Location VARCHAR(100),
    V_TAT NUMERIC,
    C_TAT NUMERIC,
    Canceled_Rides_by_Customer VARCHAR(100),
    Canceled_Rides_by_Driver VARCHAR(100),
    Incomplete_Rides VARCHAR(10),
    Incomplete_Rides_Reason VARCHAR(100),
    Booking_Value NUMERIC,
    Payment_Method VARCHAR(50),
    Ride_Distance NUMERIC,
    Driver_Ratings NUMERIC,
    Customer_Rating NUMERIC
);

-- Enforce standard table baseline primary key constraint for identity mapping
ALTER TABLE ola_bookings ADD CONSTRAINT pk_booking_id PRIMARY KEY (Booking_ID);