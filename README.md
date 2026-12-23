# Airline Booking and Flight Performance Analysis (SQLite)

A small relational database project built for an MBA database management assignment. It uses fictional airline bookings to study route-level payments, passenger preferences and cancellations.

## Questions explored

1. Which routes have the highest completed booking payments?
2. Which travel classes and payment methods appear most often?
3. Which flights have cancelled bookings?

## Database structure

| Table | Records | Purpose |
|---|---:|---|
| `passengers` | 20 | Passenger details |
| `flights` | 20 | Routes, dates, base fares and flight status |
| `bookings` | 30 | Passenger-to-flight bookings |
| `payments` | 30 | Booking payments and refunds |

**Relationships:** `passengers (1) -> (many) bookings`; `flights (1) -> (many) bookings`; `bookings (1) -> (0 or 1) payments`. Primary and foreign keys connect the records. The tables were designed to follow 1NF, 2NF and 3NF under the stated business rules.

## SQL topics demonstrated

`SELECT`, `WHERE`, `AND`, `OR`, `IN`, `BETWEEN`, `LIKE`, `ORDER BY`, `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `INNER JOIN`, `LEFT JOIN`, three-table JOIN, JOIN with aggregation, subquery, `CASE`, `UPDATE`, `DELETE`, and `ALTER TABLE`.

## Selected findings

- Delhi to Bengaluru: **INR 36,500** in completed booking payments, the highest route in the sample.
- Economy: **21 of 30 bookings (70%)**.
- UPI: **12 of 30 payment records (40%)**.
- Cancelled bookings: **4 of 30 (13.33%)**.
- Completed booking payments: **INR 229,400**; refunded payments: **INR 24,800**.

These are findings from a **fictional dataset**, not a real airline. Completed payments are advance booking receipts, not proof that a flight has operated.

## Running the project

1. Open a **fresh SQLite database** in SQLite Online or another SQLite environment.
2. Open `airlineanalysis.sql` and execute the statements **in order**.
3. Check that the four tables contain **20, 20, 30 and 30** rows.
4. Run `PRAGMA foreign_key_check;` — it should return no rows.
5. Run the numbered queries to reproduce the analyses.

**Warning:** The script starts with `DROP TABLE IF EXISTS` commands. Do not run it against a database you need to preserve.

## Suggested repository layout

```text
Airline-SQL-Analysis/
├── README.md
├── airlineanalysis.sql
├── Airline_SQL_Project_Report.docx
├── Airline_SQL_Presentation.pptx
├── diagrams/
│   └── airline_er_diagram.png
└── screenshots/
    └── numbered SQL evidence screenshots
```

## Limits and next steps

This dataset does not include aircraft capacity, operating costs, passenger feedback or cancellation reasons. Future analysis could include those fields to estimate occupancy and profitability more accurately.

## Academic context

MBA Database System & Database Management group project. Add group members, SAP IDs, query ownership and an accurate acknowledgement of assistance before submission.
