# ERP System — MySQL

Enterprise Resource Planning database for a manufacturing company. Covers inventory, procurement, sales, finance (GL), and HR in a single schema.

## Modules

| Module | Key Tables |
|--------|-----------|
| Organization | `company`, `department`, `employee` |
| Inventory | `product`, `warehouse`, `inventory`, `inventory_movement` |
| Procurement | `vendor`, `purchase_order`, `po_line_item` |
| Sales | `customer`, `sales_order`, `so_line_item` |
| Finance / GL | `gl_account`, `journal_entry`, `journal_line` |

## Setup

```sql
mysql -u root -p < schema.sql
mysql -u root -p erp_system < seed_data.sql
mysql -u root -p erp_system < queries.sql
```

## Views

| View | Purpose |
|------|---------|
| `v_inventory_status` | Stock levels with reorder alerts |
| `v_open_purchase_orders` | All open POs with overdue flag |
| `v_sales_pipeline` | Active sales orders with rep info |

## Design Notes

- `inventory.qty_available` is a **generated column** (qty_on_hand − qty_reserved) — no sync needed
- `inventory_movement` acts as a full audit trail for stock changes (receipts, shipments, adjustments)
- GL uses double-entry: every journal entry must have matching debits = credits
- Chart of accounts is hierarchical (`parent_id` self-reference)
- Multi-warehouse support built in from the start
