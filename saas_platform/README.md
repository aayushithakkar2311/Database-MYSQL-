# Multi-Tenant SaaS Platform — MySQL

Database schema for a B2B SaaS product. Handles tenants, subscriptions, billing, feature flags, usage metering, and audit logging.

## Schema Overview

| Module | Tables |
|--------|--------|
| Plans & Features | `plan`, `feature`, `plan_feature` |
| Tenants | `tenant`, `tenant_feature_override` |
| Subscriptions | `subscription` |
| Users & Sessions | `user`, `user_session` |
| Billing | `invoice`, `payment` |
| Usage Metering | `usage_record` |
| Audit | `activity_log` |

## Setup

```sql
mysql -u root -p < schema.sql
mysql -u root -p saas_platform < seed_data.sql
```

## Key Concepts

### Feature Flags
Features are assigned per plan via `plan_feature`. Individual tenants can get overrides via `tenant_feature_override` (e.g., giving a trial user early access to a feature). The `queries.sql` shows how to resolve the effective value with `COALESCE`.

### Subscriptions
`subscription.status` drives tenant access — your application should gate features behind `status IN ('active', 'trialing')`. The `cancel_at_period_end` flag handles graceful cancellations.

### Usage Metering
`usage_record` stores daily snapshots per metric (`api_calls`, `active_users`, `storage_gb`). Aggregate over date ranges for billing calculations or limit enforcement.

### Multi-tenancy Isolation
Every user-data table has `tenant_id`. Always filter by `tenant_id` in application queries — never expose cross-tenant data.

## Views

| View | Purpose |
|------|---------|
| `v_tenant_health` | Health dashboard — login recency, user count, plan |
| `v_mrr_by_plan` | MRR breakdown normalised from monthly/annual plans |

## Notes

- Passwords are `bcrypt` hashed (placeholder hashes in seed data)
- `activity_log` uses `ROW_FORMAT=COMPRESSED` — grows quickly
- `stripe_sub_id` / `stripe_invoice_id` fields link to Stripe for payment processing
- Add a `deleted_at` column (soft deletes) before going to production
