# Banking & Financial System — MySQL

Core banking database schema covering retail and SME banking operations.

## Modules

| Module | Tables |
|--------|--------|
| Customer & KYC | `customer`, `country` |
| Accounts | `account`, `account_type`, `currency`, `branch` |
| Transactions | `transaction`, `transaction_type` |
| Loans | `loan`, `loan_product`, `loan_repayment` |
| Cards | `card` |
| Risk & Compliance | `fraud_alert`, `audit_log` |

## Setup

```sql
-- 1. Create schema
mysql -u root -p < schema.sql

-- 2. Load seed data
mysql -u root -p banking_system < seed_data.sql

-- 3. Run sample queries
mysql -u root -p banking_system < queries.sql
```

## Key Features

- **Atomic fund transfers** via `sp_transfer_funds` stored procedure (uses transactions, prevents partial updates)
- **Append-only transaction ledger** — transactions are never updated or deleted
- **Multi-currency support** — accounts can hold different currencies
- **Audit log** — JSON-based before/after value tracking for all entity changes
- **Fraud alerts** — risk scoring linked to transactions

## Views

| View | Purpose |
|------|---------|
| `v_account_summary` | Quick snapshot of all accounts with customer info |
| `v_overdue_loans` | All NPA / past-due loans with borrower contact details |

## Notes

- Card numbers are stored as masked tokens only (PCI-DSS compliance)
- `audit_log` should be written to by application triggers or middleware
- Extend `fraud_alert` with ML risk scores from your fraud engine
