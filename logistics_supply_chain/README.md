# Logistics & Supply Chain Management — MySQL

End-to-end supply chain database covering shipments, carriers, warehouses, customs, and trade lane management.

## Modules

| Module | Tables |
|--------|--------|
| Locations | `location`, `country` |
| Carriers & Fleet | `carrier`, `vehicle` |
| Products | `product`, `product_category` |
| Warehouse | `warehouse_inventory` |
| Shipments | `shipment`, `shipment_item`, `shipment_event` |
| Trade Lanes | `trade_lane` |
| Customs | `customs_declaration` |

## Setup

```sql
mysql -u root -p < schema.sql
mysql -u root -p logistics_scm < seed_data.sql
mysql -u root -p logistics_scm < queries.sql
```

## Views

| View | Purpose |
|------|---------|
| `v_shipment_kpi` | Monthly KPIs — shipment count, weight, cost, avg transit |
| `v_carrier_performance` | On-time delivery % and failure rates per carrier |

## Key Design Decisions

- **`shipment_event` is append-only** — never update tracking events, just insert new ones. This gives a complete chain-of-custody history
- **`location_type` enum** covers all node types in a supply chain (warehouse, port, airport, DC, customer)
- **`incoterm` field** on shipments tracks who bears freight/risk (FOB, CIF, DAP, etc.)
- **HS codes** on both `product` and `shipment_item` — the item-level code can differ for customs purposes
- **`requires_cold_chain`** flag enables filtering for temperature-sensitive cargo compliance checks

## Extending

- Add `shipment_milestone` for SLA tracking (e.g., must clear customs within X days)
- Add `freight_quote` table to track carrier rate comparisons before booking
- Add `damage_claim` table linked to `shipment_id` for loss/damage management
