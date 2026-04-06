# Library Management System

A MySQL database schema for managing a public library — books, members, loans, reservations, and fines.

## Overview

Tracks the full lifecycle of book lending: cataloguing books by author and category, registering members with different membership tiers, checking books in/out, and calculating overdue fines.

## Schema

| Table | Description |
|-------|-------------|
| `authors` | Author biographical info |
| `categories` | Book genre/category classifications |
| `books` | Book catalogue with copy counts |
| `members` | Library cardholders |
| `loans` | Checkout/return records with fine tracking |
| `reservations` | Holds on currently-unavailable books |

Includes two views (`v_overdue_loans`, `v_book_availability`) and two stored procedures (`sp_checkout_book`, `sp_return_book`).

## How to Run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
mysql -u root -p library_db < queries.sql
```

Or interactively:

```sql
SOURCE /path/to/schema.sql;
SOURCE /path/to/seed_data.sql;
```

## Sample Data

- 15 authors (Orwell, King, Morrison, Murakami, etc.)
- 27 books across 10 categories
- 18 members (standard, student, senior, premium tiers)
- 35 loans — mix of returned, active, and overdue

## Queries Included

- Overdue loans with fine calculation
- Most popular books by checkout count
- Member activity and late return history
- Books by category with availability stats
- Members with unpaid fines
- Monthly loan volume trends
- Authors by total checkouts
