# Airline Booking and Flight Performance Analysis Using SQL

## Project Overview

This project focuses on analysing airline booking and flight data using SQL and SQLite. The main objective is to understand passenger booking behaviour, route-level booking revenue, travel class preferences, payment methods and booking cancellations.

The project combines relational database management with business analytics to demonstrate how structured data can support managerial decision-making.

## Project Objectives

- Identify routes generating the highest booking payments.
- Analyse passenger booking behaviour.
- Understand travel class preferences.
- Identify frequently used payment methods.
- Analyse flight and booking cancellations.
- Maintain data consistency through database normalization.
- Generate meaningful business insights using SQL.

## Tools and Technologies

- SQL
- SQLite
- SQLite Online
- dbdiagram.io
- Relational Database Management System (RDBMS)

## Dataset Description

The database contains 100 fictional records distributed across four interconnected tables.

| Table | Records | Description |
|---|---:|---|
| Passengers | 20 | Passenger information |
| Flights | 20 | Flight routes, prices and status |
| Bookings | 30 | Passenger booking information |
| Payments | 30 | Payment transactions and refunds |
| Total | 100 | Total database records |

## Entity Relationship Diagram (ERD)

![Airline ER Diagram](airline_er_diagram.webp)

The database consists of four interconnected tables using primary and foreign keys.

### Database Relationships

- Passengers to Bookings: One-to-Many
- Flights to Bookings: One-to-Many
- Bookings to Payments: One-to-Zero-or-One

## Database Normalization

The database was designed following the principles of:

- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

Normalization helps reduce data redundancy, improve data consistency and maintain relationships between tables.

## SQL Concepts Implemented

### Basic SQL

- SELECT
- WHERE
- AND and OR
- IN
- BETWEEN
- LIKE
- ORDER BY

### Data Aggregation

- COUNT
- SUM
- AVG
- MIN and MAX
- GROUP BY
- HAVING

### Intermediate SQL

- INNER JOIN
- LEFT JOIN
- Multiple Table Joins
- Subqueries
- CASE Expressions

### Database Management

- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- ALTER TABLE
- Primary Keys
- Foreign Keys
- UNIQUE Constraints
- Data Integrity Validation

## Business Analysis

### Route Performance Analysis

Identified routes generating the highest completed booking payments by combining flight, booking and payment information.

### Passenger Analysis

Analysed passenger information and identified passengers who had not made any bookings.

### Travel Class Analysis

Compared Economy and Business Class booking preferences.

### Payment Analysis

Examined payment methods, completed transactions and refunded amounts.

### Cancellation Analysis

Identified cancelled bookings and distinguished booking cancellations from flight cancellations.

### Flight Pricing Analysis

Analysed average ticket prices and classified scheduled flights into Budget, Mid-Range and Premium categories.

## Key Findings

| Business Metric | Result |
|---|---:|
| Total Bookings | 30 |
| Confirmed Bookings | 26 |
| Cancelled Bookings | 4 |
| Cancellation Rate | 13.33% |
| Completed Booking Payments | INR 229,400 |
| Refunded Payments | INR 24,800 |
| Highest Performing Route | Delhi-Bengaluru |
| Highest Route Booking Receipts | INR 36,500 |
| Economy Class Booking Share | 70% |
| UPI Payment Share | 40% |
| Passengers Without Bookings | 25% |

## Business Recommendations

- Review demand and pricing on high-performing routes.
- Investigate the reasons behind booking cancellations.
- Maintain reliable UPI and credit card payment facilities.
- Develop customer engagement strategies for passengers without bookings.
- Collect additional operational data to support future business decisions.

## Repository Contents

- airline_analysis.sql - Database creation, data insertion and SQL analysis.
- airline_er_diagram.webp - Entity Relationship Diagram.
- Airline_Report.docx - Detailed project report and business findings.
- Airline_Database_Normalization.docx - Database normalization documentation.
- README.md - Project overview and documentation.

## How to Run the Project

1. Download or clone this repository.
2. Open SQLite Online or another SQLite-compatible tool.
3. Create a fresh SQLite database.
4. Open the airline_analysis.sql file.
5. Execute the SQL statements in sequence.
6. Explore the tables and analytical query results.
7. Run PRAGMA foreign_key_check to verify database integrity.

Note: The SQL script contains DROP TABLE statements. Always execute it in a fresh database to avoid losing existing data.

## Project Limitations

- The dataset is fictional and created for academic purposes.
- The dataset contains a limited number of records.
- Aircraft capacity and operating costs are not included.
- Actual flight departure outcomes are not available.
- Detailed cancellation reasons are not available.
- Completed booking payments represent booking receipts rather than revenue earned from completed flights.

## Future Scope

- Analyse larger airline datasets.
- Introduce aircraft capacity and occupancy analysis.
- Perform route profitability analysis.
- Analyse customer loyalty and retention.
- Develop interactive business intelligence dashboards.

## Conclusion

This project demonstrates the practical application of SQL and relational database management in the airline industry. It highlights how structured databases, SQL queries and business analytics can be combined to generate meaningful insights and support managerial decision-making.
