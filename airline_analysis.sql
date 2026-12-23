
-- ============================================================
-- AIRLINE BOOKING AND FLIGHT PERFORMANCE ANALYSIS
-- MBA Database Management Project
-- Database: SQLite
--
-- Project Objectives:
-- 1. Analyze airline route revenue.
-- 2. Understand passenger booking and payment preferences.
-- 3. Analyze booking cancellations and flight performance.
--
-- Dataset: Fictional airline data for academic purposes.
-- Currency: Indian Rupees (INR)
-- ============================================================


-- ============================================================
-- SECTION 1: DATABASE SETUP
-- ============================================================

-- Enable foreign key enforcement in SQLite.

PRAGMA foreign_keys = ON;


-- Remove existing tables to allow a fresh database setup.
-- Child tables are removed before parent tables.

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS flights;
DROP TABLE IF EXISTS passengers;


-- ============================================================
-- SECTION 2: CREATE TABLES
-- ============================================================

-- TABLE 1: PASSENGERS
-- Stores passenger information.
-- passenger_id is the primary key.

CREATE TABLE passengers (
    passenger_id INTEGER PRIMARY KEY,
    passenger_name TEXT NOT NULL,
    gender TEXT NOT NULL,
    city TEXT NOT NULL,
    nationality TEXT NOT NULL,
    email TEXT UNIQUE
);


-- TABLE 2: FLIGHTS
-- Stores flight details and route information.
-- Each flight has a unique flight number.

CREATE TABLE flights (
    flight_id INTEGER PRIMARY KEY,
    flight_number TEXT NOT NULL UNIQUE,
    origin TEXT NOT NULL,
    destination TEXT NOT NULL,
    departure_date TEXT NOT NULL,
    ticket_price REAL NOT NULL,
    flight_status TEXT NOT NULL
);


-- TABLE 3: BOOKINGS
-- Connects passengers with flights.
-- A passenger can make multiple bookings.
-- A flight can have multiple bookings.

CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    passenger_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,
    booking_date TEXT NOT NULL,
    travel_class TEXT NOT NULL,
    booking_status TEXT NOT NULL,

    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),

    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id)
);


-- TABLE 4: PAYMENTS
-- Stores payment information for bookings.
-- UNIQUE booking_id allows at most one payment per booking.

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    booking_id INTEGER NOT NULL UNIQUE,
    amount REAL NOT NULL,
    payment_method TEXT NOT NULL,
    payment_status TEXT NOT NULL,
    payment_date TEXT NOT NULL,

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
);


-- ============================================================
-- SECTION 3: INSERT PASSENGER DATA
-- ============================================================

-- Insert 20 fictional passenger records.

INSERT INTO passengers
(passenger_id, passenger_name, gender, city, nationality, email)
VALUES
(1, 'Aarav Sharma', 'Male', 'Delhi', 'Indian', 'aarav.sharma@example.com'),
(2, 'Ananya Verma', 'Female', 'Mumbai', 'Indian', 'ananya.verma@example.com'),
(3, 'Rohan Mehta', 'Male', 'Ahmedabad', 'Indian', 'rohan.mehta@example.com'),
(4, 'Priya Nair', 'Female', 'Kochi', 'Indian', 'priya.nair@example.com'),
(5, 'Arjun Singh', 'Male', 'Jaipur', 'Indian', 'arjun.singh@example.com'),
(6, 'Ishita Kapoor', 'Female', 'Delhi', 'Indian', 'ishita.kapoor@example.com'),
(7, 'Kabir Joshi', 'Male', 'Pune', 'Indian', 'kabir.joshi@example.com'),
(8, 'Meera Iyer', 'Female', 'Chennai', 'Indian', 'meera.iyer@example.com'),
(9, 'Aditya Rao', 'Male', 'Hyderabad', 'Indian', 'aditya.rao@example.com'),
(10, 'Sneha Gupta', 'Female', 'Kolkata', 'Indian', 'sneha.gupta@example.com'),
(11, 'Rahul Malhotra', 'Male', 'Chandigarh', 'Indian', 'rahul.malhotra@example.com'),
(12, 'Neha Reddy', 'Female', 'Bengaluru', 'Indian', 'neha.reddy@example.com'),
(13, 'Vikram Patel', 'Male', 'Surat', 'Indian', 'vikram.patel@example.com'),
(14, 'Kavya Menon', 'Female', 'Kochi', 'Indian', 'kavya.menon@example.com'),
(15, 'Siddharth Jain', 'Male', 'Delhi', 'Indian', 'siddharth.jain@example.com'),
(16, 'Riya Bose', 'Female', 'Kolkata', 'Indian', 'riya.bose@example.com'),
(17, 'Karan Shah', 'Male', 'Mumbai', 'Indian', 'karan.shah@example.com'),
(18, 'Aditi Mishra', 'Female', 'Lucknow', 'Indian', 'aditi.mishra@example.com'),
(19, 'Dev Khanna', 'Male', 'Dehradun', 'Indian', 'dev.khanna@example.com'),
(20, 'Simran Kaur', 'Female', 'Amritsar', 'Indian', 'simran.kaur@example.com');


-- ============================================================
-- SECTION 4: INSERT FLIGHT DATA
-- ============================================================

-- Insert 20 fictional flights.
-- Flights operate between different Indian cities.

INSERT INTO flights
(flight_id, flight_number, origin, destination,
 departure_date, ticket_price, flight_status)
VALUES
(101, 'AI201', 'Delhi', 'Mumbai', '2026-12-01', 6500, 'Scheduled'),
(102, 'AI202', 'Mumbai', 'Delhi', '2026-12-02', 6200, 'Scheduled'),
(103, 'AI203', 'Delhi', 'Bengaluru', '2026-12-03', 8500, 'Scheduled'),
(104, 'AI204', 'Bengaluru', 'Delhi', '2026-12-04', 8200, 'Scheduled'),
(105, 'AI205', 'Mumbai', 'Bengaluru', '2026-12-05', 7200, 'Scheduled'),
(106, 'AI206', 'Bengaluru', 'Mumbai', '2026-12-06', 7000, 'Scheduled'),
(107, 'AI207', 'Delhi', 'Kolkata', '2026-12-07', 7800, 'Scheduled'),
(108, 'AI208', 'Kolkata', 'Delhi', '2026-12-08', 7600, 'Cancelled'),
(109, 'AI209', 'Delhi', 'Chennai', '2026-12-09', 8800, 'Scheduled'),
(110, 'AI210', 'Chennai', 'Delhi', '2026-12-10', 8600, 'Scheduled'),
(111, 'AI211', 'Mumbai', 'Goa', '2026-12-11', 4500, 'Scheduled'),
(112, 'AI212', 'Goa', 'Mumbai', '2026-12-12', 4300, 'Scheduled'),
(113, 'AI213', 'Delhi', 'Goa', '2026-12-13', 7000, 'Cancelled'),
(114, 'AI214', 'Goa', 'Delhi', '2026-12-14', 6800, 'Scheduled'),
(115, 'AI215', 'Hyderabad', 'Mumbai', '2026-12-15', 6100, 'Scheduled'),
(116, 'AI216', 'Mumbai', 'Hyderabad', '2026-12-16', 6300, 'Scheduled'),
(117, 'AI217', 'Delhi', 'Pune', '2026-12-17', 5900, 'Scheduled'),
(118, 'AI218', 'Pune', 'Delhi', '2026-12-18', 5700, 'Cancelled'),
(119, 'AI219', 'Bengaluru', 'Kolkata', '2026-12-19', 7400, 'Scheduled'),
(120, 'AI220', 'Kolkata', 'Bengaluru', '2026-12-20', 7300, 'Scheduled');


-- ============================================================
-- SECTION 5: INSERT BOOKING DATA
-- ============================================================

-- Insert 30 booking records.
-- Some passengers have multiple bookings.
-- Passengers 16 to 20 have no bookings.
-- This helps demonstrate LEFT JOIN.
-- Four bookings are cancelled.

INSERT INTO bookings
(booking_id, passenger_id, flight_id,
 booking_date, travel_class, booking_status)
VALUES
(1001, 1, 101, '2026-11-01', 'Economy', 'Confirmed'),
(1002, 2, 101, '2026-11-02', 'Business', 'Confirmed'),
(1003, 3, 102, '2026-11-03', 'Economy', 'Confirmed'),
(1004, 4, 103, '2026-11-04', 'Economy', 'Confirmed'),
(1005, 5, 103, '2026-11-05', 'Business', 'Confirmed'),
(1006, 6, 104, '2026-11-06', 'Economy', 'Confirmed'),
(1007, 7, 105, '2026-11-07', 'Economy', 'Confirmed'),
(1008, 8, 105, '2026-11-08', 'Business', 'Confirmed'),
(1009, 9, 106, '2026-11-09', 'Economy', 'Confirmed'),
(1010, 10, 107, '2026-11-10', 'Economy', 'Confirmed'),
(1011, 11, 108, '2026-11-11', 'Economy', 'Cancelled'),
(1012, 12, 109, '2026-11-12', 'Business', 'Confirmed'),
(1013, 13, 110, '2026-11-13', 'Economy', 'Confirmed'),
(1014, 14, 111, '2026-11-14', 'Economy', 'Confirmed'),
(1015, 15, 112, '2026-11-15', 'Business', 'Confirmed'),
(1016, 1, 113, '2026-11-16', 'Economy', 'Cancelled'),
(1017, 2, 114, '2026-11-17', 'Economy', 'Confirmed'),
(1018, 3, 115, '2026-11-18', 'Business', 'Confirmed'),
(1019, 4, 116, '2026-11-19', 'Economy', 'Confirmed'),
(1020, 5, 117, '2026-11-20', 'Economy', 'Confirmed'),
(1021, 6, 118, '2026-11-21', 'Economy', 'Cancelled'),
(1022, 7, 119, '2026-11-22', 'Business', 'Confirmed'),
(1023, 8, 120, '2026-11-23', 'Economy', 'Confirmed'),
(1024, 9, 101, '2026-11-24', 'Economy', 'Confirmed'),
(1025, 10, 103, '2026-11-24', 'Business', 'Confirmed'),
(1026, 11, 105, '2026-11-24', 'Economy', 'Confirmed'),
(1027, 12, 107, '2026-11-24', 'Economy', 'Confirmed'),
(1028, 13, 109, '2026-11-24', 'Business', 'Confirmed'),
(1029, 14, 111, '2026-11-24', 'Economy', 'Cancelled'),
(1030, 15, 115, '2026-11-24', 'Economy', 'Confirmed');


-- ============================================================
-- SECTION 6: INSERT PAYMENT DATA
-- ============================================================

-- Insert 30 payment records.
-- Confirmed bookings have completed payments.
-- Cancelled bookings have refunded payments.
-- Payment amounts are fictional final ticket charges.

INSERT INTO payments
(payment_id, booking_id, amount, payment_method,
 payment_status, payment_date)
VALUES
(5001, 1001, 6500, 'UPI', 'Completed', '2026-11-01'),
(5002, 1002, 11000, 'Credit Card', 'Completed', '2026-11-02'),
(5003, 1003, 6200, 'Debit Card', 'Completed', '2026-11-03'),
(5004, 1004, 8500, 'UPI', 'Completed', '2026-11-04'),
(5005, 1005, 14000, 'Credit Card', 'Completed', '2026-11-05'),
(5006, 1006, 8200, 'Net Banking', 'Completed', '2026-11-06'),
(5007, 1007, 7200, 'UPI', 'Completed', '2026-11-07'),
(5008, 1008, 12000, 'Credit Card', 'Completed', '2026-11-08'),
(5009, 1009, 7000, 'Debit Card', 'Completed', '2026-11-09'),
(5010, 1010, 7800, 'UPI', 'Completed', '2026-11-10'),
(5011, 1011, 7600, 'UPI', 'Refunded', '2026-11-11'),
(5012, 1012, 14500, 'Credit Card', 'Completed', '2026-11-12'),
(5013, 1013, 8600, 'Debit Card', 'Completed', '2026-11-13'),
(5014, 1014, 4500, 'UPI', 'Completed', '2026-11-14'),
(5015, 1015, 7500, 'Credit Card', 'Completed', '2026-11-15'),
(5016, 1016, 7000, 'Net Banking', 'Refunded', '2026-11-16'),
(5017, 1017, 6800, 'UPI', 'Completed', '2026-11-17'),
(5018, 1018, 10500, 'Credit Card', 'Completed', '2026-11-18'),
(5019, 1019, 6300, 'Debit Card', 'Completed', '2026-11-19'),
(5020, 1020, 5900, 'UPI', 'Completed', '2026-11-20'),
(5021, 1021, 5700, 'UPI', 'Refunded', '2026-11-21'),
(5022, 1022, 12500, 'Credit Card', 'Completed', '2026-11-22'),
(5023, 1023, 7300, 'Debit Card', 'Completed', '2026-11-23'),
(5024, 1024, 6500, 'UPI', 'Completed', '2026-11-24'),
(5025, 1025, 14000, 'Credit Card', 'Completed', '2026-11-24'),
(5026, 1026, 7200, 'Net Banking', 'Completed', '2026-11-24'),
(5027, 1027, 7800, 'UPI', 'Completed', '2026-11-24'),
(5028, 1028, 15000, 'Credit Card', 'Completed', '2026-11-24'),
(5029, 1029, 4500, 'Debit Card', 'Refunded', '2026-11-24'),
(5030, 1030, 6100, 'UPI', 'Completed', '2026-11-24');


-- ============================================================
-- SECTION 7: DATABASE VALIDATION
-- ============================================================

-- Check the number of records in each table.
-- Expected total: 100 records.

SELECT 'Passengers' AS table_name,
       COUNT(*) AS total_records
FROM passengers

UNION ALL

SELECT 'Flights', COUNT(*)
FROM flights

UNION ALL

SELECT 'Bookings', COUNT(*)
FROM bookings

UNION ALL

SELECT 'Payments', COUNT(*)
FROM payments;


-- Check foreign key relationships.

PRAGMA foreign_key_list(bookings);

PRAGMA foreign_key_list(payments);


-- Check whether foreign key violations exist.
-- An empty result means no violations were found.

PRAGMA foreign_key_check;


-- ============================================================
-- SECTION 8: SQL ANALYSIS
-- ============================================================


-- ------------------------------------------------------------
-- QUERY 1: SELECT + WHERE
-- Business Question:
-- Which passengers are from Delhi?
-- ------------------------------------------------------------

SELECT
    passenger_id,
    passenger_name,
    city,
    nationality
FROM passengers
WHERE city = 'Delhi'
ORDER BY passenger_id;


-- ------------------------------------------------------------
-- QUERY 2: AND / OR
-- Business Question:
-- Which scheduled flights depart from Delhi or Mumbai
-- and have ticket prices above INR 6000?
-- ------------------------------------------------------------

SELECT
    flight_id,
    flight_number,
    origin,
    destination,
    ticket_price,
    flight_status
FROM flights
WHERE (origin = 'Delhi' OR origin = 'Mumbai')
  AND ticket_price > 6000
  AND flight_status = 'Scheduled'
ORDER BY ticket_price DESC;


-- ------------------------------------------------------------
-- QUERY 3: IN OPERATOR
-- Business Question:
-- Which scheduled flights depart from Delhi,
-- Mumbai or Bengaluru?
-- ------------------------------------------------------------

SELECT
    flight_id,
    flight_number,
    origin,
    destination,
    ticket_price,
    flight_status
FROM flights
WHERE origin IN ('Delhi', 'Mumbai', 'Bengaluru')
  AND flight_status = 'Scheduled'
ORDER BY origin, flight_number;


-- ------------------------------------------------------------
-- QUERY 4: BETWEEN OPERATOR
-- Business Question:
-- Which scheduled flights have ticket prices
-- between INR 5000 and INR 7000?
-- ------------------------------------------------------------

SELECT
    flight_id,
    flight_number,
    origin,
    destination,
    ticket_price
FROM flights
WHERE ticket_price BETWEEN 5000 AND 7000
  AND flight_status = 'Scheduled'
ORDER BY ticket_price ASC;


-- ------------------------------------------------------------
-- QUERY 5: LIKE OPERATOR
-- Business Question:
-- Which passenger names start with the letter A?
-- ------------------------------------------------------------

SELECT
    passenger_id,
    passenger_name,
    city
FROM passengers
WHERE passenger_name LIKE 'A%'
ORDER BY passenger_name;


-- ------------------------------------------------------------
-- QUERY 6: AGGREGATE FUNCTIONS
-- Business Question:
-- What is the overall flight pricing summary?
--
-- COUNT: Number of flights
-- SUM: Sum of base ticket prices
-- AVG: Average base ticket price
-- MIN: Lowest ticket price
-- MAX: Highest ticket price
--
-- Note: Sum of ticket prices is not booking revenue.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS total_flights,
    SUM(ticket_price) AS total_ticket_price,
    ROUND(AVG(ticket_price), 2) AS average_ticket_price,
    MIN(ticket_price) AS minimum_ticket_price,
    MAX(ticket_price) AS maximum_ticket_price
FROM flights;


-- ------------------------------------------------------------
-- QUERY 7: GROUP BY
-- Business Question:
-- How many scheduled flights depart from each city?
-- ------------------------------------------------------------

SELECT
    origin,
    COUNT(*) AS total_flights
FROM flights
WHERE flight_status = 'Scheduled'
GROUP BY origin
ORDER BY total_flights DESC, origin;


-- ------------------------------------------------------------
-- QUERY 8: HAVING
-- Business Question:
-- Which departure cities have more than
-- two scheduled flights?
-- ------------------------------------------------------------

SELECT
    origin,
    COUNT(*) AS total_flights
FROM flights
WHERE flight_status = 'Scheduled'
GROUP BY origin
HAVING COUNT(*) > 2
ORDER BY total_flights DESC;


-- ------------------------------------------------------------
-- QUERY 9: INNER JOIN
-- Business Question:
-- Which passengers have booked flights?
--
-- INNER JOIN returns matching records.
-- ------------------------------------------------------------

SELECT
    p.passenger_id,
    p.passenger_name,
    b.booking_id,
    b.flight_id,
    b.travel_class,
    b.booking_status
FROM passengers AS p
INNER JOIN bookings AS b
    ON p.passenger_id = b.passenger_id
ORDER BY b.booking_id;


-- ------------------------------------------------------------
-- QUERY 10: LEFT JOIN
-- Business Question:
-- Which passengers have not made any bookings?
--
-- LEFT JOIN keeps all passenger records.
-- IS NULL identifies passengers without matching bookings.
-- ------------------------------------------------------------

SELECT
    p.passenger_id,
    p.passenger_name,
    p.city,
    b.booking_id
FROM passengers AS p
LEFT JOIN bookings AS b
    ON p.passenger_id = b.passenger_id
WHERE b.booking_id IS NULL
ORDER BY p.passenger_id;


-- ------------------------------------------------------------
-- QUERY 11: THREE-TABLE JOIN
-- Business Question:
-- Which passengers booked which flights and routes?
--
-- Tables used:
-- passengers, bookings, flights
-- ------------------------------------------------------------

SELECT
    p.passenger_name,
    b.booking_id,
    f.flight_number,
    f.origin,
    f.destination,
    b.travel_class,
    b.booking_status
FROM passengers AS p
INNER JOIN bookings AS b
    ON p.passenger_id = b.passenger_id
INNER JOIN flights AS f
    ON b.flight_id = f.flight_id
ORDER BY b.booking_id;


-- ------------------------------------------------------------
-- QUERY 12: JOIN + GROUP BY + SUM
-- Management Question 1:
-- Which airline routes generate the highest booking revenue?
--
-- Only confirmed bookings with completed payments
-- are included.
-- Refunded payments are excluded.
-- ------------------------------------------------------------

SELECT
    f.origin,
    f.destination,
    COUNT(b.booking_id) AS total_bookings,
    SUM(p.amount) AS total_revenue
FROM flights AS f
INNER JOIN bookings AS b
    ON f.flight_id = b.flight_id
INNER JOIN payments AS p
    ON b.booking_id = p.booking_id
WHERE p.payment_status = 'Completed'
  AND b.booking_status = 'Confirmed'
GROUP BY f.origin, f.destination
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- QUERY 13: SUBQUERY
-- Business Question:
-- Which scheduled flights have ticket prices
-- above the overall average ticket price?
-- ------------------------------------------------------------

SELECT
    flight_id,
    flight_number,
    origin,
    destination,
    ticket_price
FROM flights
WHERE ticket_price > (
    SELECT AVG(ticket_price)
    FROM flights
)
AND flight_status = 'Scheduled'
ORDER BY ticket_price DESC;


-- ------------------------------------------------------------
-- QUERY 14: CASE EXPRESSION
-- Business Question:
-- How can scheduled flights be classified
-- into different price categories?
--
-- Premium: INR 8000 and above
-- Mid-Range: INR 6000 to INR 7999
-- Budget: Below INR 6000
-- ------------------------------------------------------------

SELECT
    flight_number,
    origin,
    destination,
    ticket_price,
    CASE
        WHEN ticket_price >= 8000 THEN 'Premium'
        WHEN ticket_price >= 6000 THEN 'Mid-Range'
        ELSE 'Budget'
    END AS price_category
FROM flights
WHERE flight_status = 'Scheduled'
ORDER BY ticket_price DESC;


-- ------------------------------------------------------------
-- QUERY 15: TRAVEL CLASS ANALYSIS
-- Management Question 2:
-- Which travel class is most frequently booked?
--
-- Includes confirmed and cancelled booking records.
-- ------------------------------------------------------------

SELECT
    travel_class,
    COUNT(*) AS total_bookings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM bookings),
        2
    ) AS booking_percentage
FROM bookings
GROUP BY travel_class
ORDER BY total_bookings DESC;


-- ------------------------------------------------------------
-- QUERY 16: PAYMENT METHOD ANALYSIS
-- Management Question 2:
-- Which payment methods are most frequently used?
--
-- Includes completed and refunded payment records.
-- ------------------------------------------------------------

SELECT
    payment_method,
    COUNT(*) AS total_payments,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM payments),
        2
    ) AS payment_percentage
FROM payments
GROUP BY payment_method
ORDER BY total_payments DESC;


-- ------------------------------------------------------------
-- QUERY 17: CANCELLATION ANALYSIS
-- Management Question 3:
-- Which flights have cancelled bookings?
--
-- A cancelled booking does not always mean
-- that the flight itself was cancelled.
-- ------------------------------------------------------------

SELECT
    f.flight_number,
    f.origin,
    f.destination,
    f.flight_status,
    COUNT(b.booking_id) AS cancelled_bookings
FROM flights AS f
INNER JOIN bookings AS b
    ON f.flight_id = b.flight_id
WHERE b.booking_status = 'Cancelled'
GROUP BY
    f.flight_id,
    f.flight_number,
    f.origin,
    f.destination,
    f.flight_status
ORDER BY cancelled_bookings DESC, f.flight_number;


-- ============================================================
-- SECTION 9: DATA MODIFICATION OPERATIONS
-- ============================================================


-- ------------------------------------------------------------
-- QUERY 18: UPDATE
-- Business Purpose:
-- Correct a passenger's city information.
--
-- Passenger 19 is changed from Dehradun to New Delhi.
-- ------------------------------------------------------------

-- Before UPDATE

SELECT
    passenger_id,
    passenger_name,
    city
FROM passengers
WHERE passenger_id = 19;


-- Execute UPDATE

UPDATE passengers
SET city = 'New Delhi'
WHERE passenger_id = 19;


-- After UPDATE

SELECT
    passenger_id,
    passenger_name,
    city
FROM passengers
WHERE passenger_id = 19;


-- ------------------------------------------------------------
-- QUERY 19: DELETE
-- Business Purpose:
-- Remove an unnecessary temporary passenger record.
--
-- A temporary record is inserted for demonstration.
-- The original 20 passengers are preserved.
-- ------------------------------------------------------------

-- Insert temporary record

INSERT INTO passengers
(passenger_id, passenger_name, gender,
 city, nationality, email)
VALUES
(21, 'Test Passenger', 'Male', 'Delhi',
 'Indian', 'test.passenger@example.com');


-- Before DELETE

SELECT
    passenger_id,
    passenger_name,
    city,
    email
FROM passengers
WHERE passenger_id = 21;


-- Execute DELETE

DELETE FROM passengers
WHERE passenger_id = 21;


-- After DELETE
-- Expected result: No rows.

SELECT
    passenger_id,
    passenger_name,
    city,
    email
FROM passengers
WHERE passenger_id = 21;


-- Verify original passenger count.

SELECT COUNT(*) AS total_passengers
FROM passengers;


-- ------------------------------------------------------------
-- QUERY 20: ALTER TABLE
-- Business Purpose:
-- Add a loyalty membership field to passenger records.
--
-- The default membership category is Regular.
-- ------------------------------------------------------------

-- Structure before ALTER TABLE

PRAGMA table_info(passengers);


-- Add new column

ALTER TABLE passengers
ADD COLUMN loyalty_status TEXT DEFAULT 'Regular';


-- Structure after ALTER TABLE

PRAGMA table_info(passengers);


-- Check the new column values.

SELECT
    passenger_id,
    passenger_name,
    loyalty_status
FROM passengers
ORDER BY passenger_id;


-- ============================================================
-- SECTION 10: FINAL MANAGEMENT SUMMARY
-- ============================================================

-- Summarize booking and payment performance.
--
-- Completed payments are treated as advance booking
-- receipts, not revenue from flights already operated.
--
-- Refunded amounts are reported separately.

SELECT
    COUNT(*) AS total_bookings,

    SUM(CASE
        WHEN b.booking_status = 'Confirmed'
        THEN 1 ELSE 0
    END) AS confirmed_bookings,

    SUM(CASE
        WHEN b.booking_status = 'Cancelled'
        THEN 1 ELSE 0
    END) AS cancelled_bookings,

    SUM(CASE
        WHEN p.payment_status = 'Completed'
        THEN p.amount ELSE 0
    END) AS completed_payment_amount,

    SUM(CASE
        WHEN p.payment_status = 'Refunded'
        THEN p.amount ELSE 0
    END) AS refunded_amount

FROM bookings AS b
INNER JOIN payments AS p
    ON b.booking_id = p.booking_id;


-- ============================================================
-- SECTION 11: FINAL DATABASE CHECK
-- ============================================================

-- Confirm final record counts.

SELECT 'Passengers' AS table_name,
       COUNT(*) AS total_records
FROM passengers

UNION ALL

SELECT 'Flights', COUNT(*)
FROM flights

UNION ALL

SELECT 'Bookings', COUNT(*)
FROM bookings

UNION ALL

SELECT 'Payments', COUNT(*)
FROM payments;


-- Check foreign key consistency.

PRAGMA foreign_key_check;


-- ============================================================
-- END OF AIRLINE SQL PROJECT
-- ============================================================
