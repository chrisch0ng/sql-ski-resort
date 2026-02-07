# Ski Resort Reservation Database

A relational database system for managing ski resort operations including reservations, ski school lessons, equipment rentals, lodging, and dining.

![Database](https://img.shields.io/badge/Tables-17-blue)
![SQL](https://img.shields.io/badge/SQL-DB2%20%7C%20PostgreSQL-green)

## Overview

This project models a complete ski resort's operations:
- **Customer Management** - Accounts and skier profiles with payment information
- **Reservations** - Group bookings with lodging and dining reservations
- **Ski School** - Instructor scheduling and lesson enrollment
- **Equipment Rental** - Inventory tracking and rental assignments
- **Ticketing** - Season passes and day passes with inheritance pattern

### Sample Data

| Entity | Count |
|--------|-------|
| Accounts | 7 |
| Skiers | 5 |
| Reservations | 6 |
| Tickets | 10 |
| Restaurants | 5 |
| Lodging | 5 |
| Instructors | 5 |
| Lessons | 5 |
| Equipment | 5 |

## Database Schema

### Core Tables (11)

| Table | Primary Key | Description |
|-------|-------------|-------------|
| `account` | accountID | Customer accounts |
| `skier` | skierID | Individual skier profiles |
| `reservation` | reservationID | Group bookings |
| `ticket` | ticketID | Base table for lift tickets |
| `seasonal` | ticketID | Season pass tickets |
| `daypass` | ticketID | Single/multi-day tickets |
| `lodging` | lodging_name | Accommodation properties |
| `rooms` | (roomNumber, lodging_name) | Individual rooms |
| `restaurant` | restaurant_name | Dining establishments |
| `instructor` | instructorID | Ski instructors |
| `lesson` | lessonID | Scheduled lessons |
| `rental_equipment` | equipmentID | Rental gear |

### Junction Tables (6)

| Table | Relationship |
|-------|-------------|
| `skier_reservation` | Skiers ↔ Reservations |
| `skier_account` | Skiers ↔ Accounts |
| `lesson_skier` | Skiers ↔ Lessons |
| `instructor_lesson` | Instructors ↔ Lessons |
| `reservation_restaurant` | Reservations ↔ Restaurants |
| `reservation_lodging` | Reservations ↔ Lodging |

## Quick Start

```bash
# DB2 Setup
db2 connect to COMP421
db2 -tvf sql/schema/00_drop_tables.sql
db2 -tvf sql/schema/01_create_tables.sql
db2 -tvf sql/data/02_seed_data.sql

# Or PostgreSQL
psql -U postgres -d ski_resort -f sql/schema/00_drop_tables.sql
psql -U postgres -d ski_resort -f sql/schema/01_create_tables.sql
psql -U postgres -d ski_resort -f sql/data/02_seed_data.sql
```

## Project Structure

```
.
├── sql/
│   ├── schema/
│   │   ├── 00_drop_tables.sql       -- Drop statements
│   │   ├── 01_create_tables.sql     -- DDL (original)
│   │   └── 03_constraints.sql       -- CHECK constraints
│   ├── data/
│   │   └── 02_seed_data.sql         -- Sample data (original)
│   ├── queries/
│   │   └── analytics_queries.sql    -- 5 analytical queries
│   └── features/
│       ├── views.sql                -- Database views
│       ├── modifications.sql        -- UPDATE statements
│       └── advanced_sql.sql         -- Window functions
├── docs/
│   └── BUSINESS_RULES.md            -- Constraints documentation
├── diagrams/
│   └── ERD.md                       -- Entity relationship diagram
├── createtbl.log                    -- Original execution log
├── loaddata.log                     -- Original execution log
└── README.md                        -- This file
```

## SQL Features

### Analytical Queries
- 5 complex queries with CTEs and subqueries
- Multi-table joins for business insights
- Aggregation with GROUP BY

### Views
- `ExpiredCreditCards` - Payment status monitoring
- `LodgingReservationDetails` - Consolidated booking info

### Constraints
- 11 CHECK constraints for data integrity
- Date validation, condition checks, price validation

### Modifications
- Group discount application (10% off groups > 4)
- Restaurant price tier upgrades

### Advanced SQL
- Window functions (RANK, SUM OVER)
- Running totals and revenue ranking

## Entity Relationship Diagram

```
account ──< reservation >── skier
   │                          │
   └──< skier_account >───────┘
   
skier ──< ticket >── seasonal/daypass
skier ──< lesson_skier >── lesson ──< instructor_lesson >── instructor
reservation ──< reservation_lodging >── lodging ──< rooms
reservation ──< reservation_restaurant >── restaurant
```

See [diagrams/ERD.md](diagrams/ERD.md) for complete diagram.

## Original Assignment Files

- `createtbl.sql` / `createtbl.log` - Original table creation
- `droptbl.sql` / `droptbl.log` - Original drop statements
- `loaddata.sql` / `loaddata.log` - Original data insertion

## Technologies

- **Database:** IBM DB2, PostgreSQL
- **SQL:** DDL, DML, Queries, Views, Constraints

## Author

Database design project demonstrating relational schema design and SQL proficiency.
