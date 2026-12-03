/**********************************************************************************************
NAME:      EC_IT143_W5.2_HairSalon_je.sql
PURPOSE:   To answer four questions regarding the Hair Barbing Salon community data set.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   ---------------------------------------------------------
1.0     12/02/2026   James Elefue   1. Built this script for EC IT143 Assignment 5.2

RUNTIME: 
1s

NOTES: 
This script contains the four questions and answers for the Hair Salon data set.
**********************************************************************************************/

-- Q1 (Author: James Elefue): Which barber has generated the highest total revenue from their appointments? 
-- A1: Summing the price_charged from the bookings table and grouping by staff_id.
SELECT staff_id
     , SUM(price_charged) AS total_revenue
FROM dbo.bookings
GROUP BY staff_id
ORDER BY total_revenue DESC;

-- Q2 (Author: James Elefue): What is the most popular service type offered at the salon? 
-- A2: Joining bookings and services tables using the 'id' column and counting the total bookings per service name.
SELECT s.name AS service_name
     , COUNT(b.id) AS total_bookings
FROM dbo.bookings b
JOIN dbo.services s ON b.service_id = s.id
GROUP BY s.name
ORDER BY total_bookings DESC;

-- Q3 (Author: James Elefue): How many appointments has each barber completed since they were hired? 
-- A3: Counting the total bookings grouped by the staff_id.
SELECT staff_id
     , COUNT(id) AS total_appointments_completed
FROM dbo.bookings
GROUP BY staff_id;

-- Q4 (Author: Uwase Fildause Nuzula): How would you write a SQL query to find the total number of appointments for each service type (for example, Haircut vs. Shave)?
-- A4: Joining the bookings and services tables using the 'id' column, using COUNT() on 'id', and grouping by the service name.
SELECT s.name AS service_type
     , COUNT(b.id) AS total_appointments
FROM dbo.bookings b
JOIN dbo.services s ON b.service_id = s.id
GROUP BY s.name;