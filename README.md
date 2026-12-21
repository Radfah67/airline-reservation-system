# ✈️ Airline Reservation System — Relational Database

A complete relational database for an airline reservation system, built with **PostgreSQL** and **DBeaver**.
It manages customers, airports, airplanes, routes, flights, schedules, seats, reservations and seat assignments,
with primary keys, foreign keys and constraints that keep the data consistent.

This was my **first complete database project** (SQL course, Najran University).

## Entity-Relationship Diagram

![ERD](docs/ERD.png)

## Database design

9 tables:

| Table | Purpose | Key relationships |
|---|---|---|
| `Customer` | Passenger details | — |
| `Airport` | Airports by IATA code (JED, RUH, DXB…) | — |
| `Airplane` | Aircraft model and seat capacity (`CHECK Total_seat > 0`) | — |
| `Route` | Start and end airport of a route | → `Airport` (twice) |
| `Flight` | Flight number, date and status | → `Airplane` |
| `Flight_schedule` | Departure and arrival times | → `Flight` |
| `Seat` | Seat number and class on a flight | → `Flight` |
| `Reservation` | Booking date and status | → `Customer` |
| `Seat_assignment` | Links a reservation to a seat | → `Reservation`, `Seat` |

## Skills applied

- **DDL:** `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`
- **DML:** inserting related data in the correct order (parent tables before child tables)
- **Queries:** `GROUP BY` with `COUNT`, `BETWEEN` on dates, `LIKE` pattern matching on Arabic text

## Example results

Reservations per status (`GROUP BY`):

| status | total_reservations |
|---|---|
| Confirmed | 3 |
| Pending | 1 |
| Cancelled | 1 |

Flights between 1 and 20 December 2025 (`BETWEEN`):

| flight_number | date | status |
|---|---|---|
| SV100 | 2025-12-01 | Scheduled |
| GF401 | 2025-12-10 | Scheduled |
| SV205 | 2025-12-15 | Scheduled |

## How to run

Requires PostgreSQL (any recent version). With `psql` or DBeaver, run the scripts in order:

```bash
psql -U postgres -d postgres -f sql/01_create_database.sql
psql -U postgres -d airline_reservation_system_db -f sql/02_schema.sql
psql -U postgres -d airline_reservation_system_db -f sql/03_seed_data.sql
psql -U postgres -d airline_reservation_system_db -f sql/04_queries.sql
```

## Repository structure

```
airline-reservation-system/
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_schema.sql          9 tables with keys and constraints
│   ├── 03_seed_data.sql       sample data (fictional)
│   └── 04_queries.sql         analytical queries
└── docs/
    ├── ERD.png                entity-relationship diagram (draw.io)
    └── presentation.pdf       project presentation
```

All names, e-mails and phone numbers in the sample data are fictional.

**Author:** Radfah Al-Saiari — [GitHub](https://github.com/Radfah67)

## License

© All rights reserved. This work is shared for viewing only — it may not be copied, modified or reused without written permission. See [LICENSE](LICENSE).
