-- SaaS Platform Seed Data
USE saas_platform;

INSERT INTO plan VALUES
(1, 'starter',    'Starter',    'monthly',  29.00, 14, 3,   5,   500,  1, 1, 1),
(2, 'growth',     'Growth',     'monthly',  99.00, 14, 10,  25,  2000, 1, 1, 2),
(3, 'pro',        'Pro',        'monthly',  249.00, 14, 25,  100, 10000,1, 1, 3),
(4, 'enterprise', 'Enterprise', 'annual',   4999.00, 0, 500, 1000,100000,1, 0, 4),
(5, 'growth_ann', 'Growth Annual','annual', 899.00, 14, 10,  25,  2000, 1, 1, 2);

INSERT INTO feature VALUES
(1,  'basic_dashboard',      'Basic Dashboard',           'Standard analytics dashboard', 1),
(2,  'advanced_reporting',   'Advanced Reporting',        'Custom reports and scheduled exports', 1),
(3,  'api_access',           'API Access',                'REST API with authentication', 1),
(4,  'sso',                  'Single Sign-On',            'SAML/OIDC SSO integration', 1),
(5,  'audit_logs',           'Audit Logs',                'Full activity audit trail', 1),
(6,  'custom_domain',        'Custom Domain',             'Bring your own domain', 1),
(7,  'white_label',          'White Labeling',            'Remove SaaS branding', 1),
(8,  'priority_support',     'Priority Support',          '24/7 priority support channel', 1),
(9,  'data_export',          'Data Export',               'Export all data in CSV/JSON', 1),
(10, 'webhooks',             'Webhooks',                  'Real-time event webhooks', 1),
(11, 'multi_workspace',      'Multiple Workspaces',       'Multiple project workspaces', 1),
(12, 'custom_roles',         'Custom Roles & Permissions','Granular RBAC', 1);

INSERT INTO plan_feature VALUES
(1, 1, 'true'), (1, 3, 'true'), (1, 9, 'true'),
(2, 1, 'true'), (2, 2, 'true'), (2, 3, 'true'), (2, 9, 'true'), (2, 10, 'true'), (2, 11, 'true'),
(3, 1, 'true'), (3, 2, 'true'), (3, 3, 'true'), (3, 5, 'true'), (3, 6, 'true'), (3, 9, 'true'), (3, 10, 'true'), (3, 11, 'true'), (3, 12, 'true'),
(4, 1, 'true'), (4, 2, 'true'), (4, 3, 'true'), (4, 4, 'true'), (4, 5, 'true'), (4, 6, 'true'), (4, 7, 'true'), (4, 8, 'true'), (4, 9, 'true'), (4, 10, 'true'), (4, 11, 'true'), (4, 12, 'true'),
(5, 1, 'true'), (5, 2, 'true'), (5, 3, 'true'), (5, 9, 'true'), (5, 10, 'true'), (5, 11, 'true');

INSERT INTO tenant (tenant_id, tenant_slug, company_name, industry, country_code, timezone, status, trial_ends_at, created_at) VALUES
(1,  'acmecorp',       'Acme Corporation',        'Manufacturing',   'US', 'America/New_York',   'active',    NULL,                    '2023-06-15 10:00:00'),
(2,  'techflow',       'TechFlow Solutions',      'Technology',      'GB', 'Europe/London',      'active',    NULL,                    '2023-08-22 14:30:00'),
(3,  'greenvault',     'GreenVault Finance',      'Finance',         'CA', 'America/Toronto',    'active',    NULL,                    '2024-01-10 09:15:00'),
(4,  'nova-retail',    'Nova Retail Group',       'Retail',          'AU', 'Australia/Sydney',   'active',    NULL,                    '2024-03-05 07:00:00'),
(5,  'healthplus',     'HealthPlus Clinics',      'Healthcare',      'US', 'America/Chicago',    'active',    NULL,                    '2024-05-18 11:45:00'),
(6,  'mediaspark',     'MediaSpark Agency',       'Media',           'DE', 'Europe/Berlin',      'trial',     '2026-04-20 00:00:00',   '2026-04-06 08:30:00'),
(7,  'buildright',     'BuildRight Construction', 'Construction',    'US', 'America/Denver',     'active',    NULL,                    '2024-09-12 15:00:00'),
(8,  'fastfreight',    'FastFreight Logistics',   'Logistics',       'SG', 'Asia/Singapore',     'active',    NULL,                    '2024-11-30 03:00:00'),
(9,  'edunova',        'EduNova Learning',        'Education',       'IN', 'Asia/Kolkata',       'suspended', NULL,                    '2024-07-01 06:30:00'),
(10, 'pixelcraft',     'PixelCraft Studios',      'Design',          'US', 'America/Los_Angeles','trial',     '2026-04-16 00:00:00',   '2026-04-02 16:00:00'),
(11, 'skynet-erp',     'SkyNet ERP Corp.',        'Enterprise Software','US','America/New_York', 'active',    NULL,                    '2022-11-01 12:00:00'),
(12, 'bloom-health',   'Bloom Health Tech',       'Healthcare',      'US', 'America/New_York',   'churned',   NULL,                    '2023-03-20 10:00:00');

INSERT INTO subscription (sub_id, tenant_id, plan_id, status, current_period_start, current_period_end, stripe_sub_id, trial_start, trial_end) VALUES
(1,  1,  3, 'active',   '2026-03-15 00:00:00', '2026-04-15 00:00:00', 'sub_3kLmN1abc', NULL, NULL),
(2,  2,  2, 'active',   '2026-03-22 00:00:00', '2026-04-22 00:00:00', 'sub_8pQrS2def', NULL, NULL),
(3,  3,  4, 'active',   '2026-01-10 00:00:00', '2027-01-10 00:00:00', 'sub_2mTuV3ghi', NULL, NULL),
(4,  4,  2, 'active',   '2026-03-05 00:00:00', '2026-04-05 00:00:00', 'sub_7wXyZ4jkl', NULL, NULL),
(5,  5,  3, 'active',   '2026-02-18 00:00:00', '2026-03-18 00:00:00', 'sub_1aAbB5mno', NULL, NULL),  -- past_due edge case
(6,  6,  1, 'trialing', '2026-04-06 00:00:00', '2026-04-20 00:00:00', NULL,             '2026-04-06 08:30:00', '2026-04-20 08:30:00'),
(7,  7,  2, 'active',   '2026-03-12 00:00:00', '2026-04-12 00:00:00', 'sub_9cDdE6pqr', NULL, NULL),
(8,  8,  5, 'active',   '2025-12-01 00:00:00', '2026-12-01 00:00:00', 'sub_4eFfG7stu', NULL, NULL),
(9,  9,  1, 'cancelled','2026-01-01 00:00:00', '2026-02-01 00:00:00', 'sub_6gHhI8vwx', NULL, NULL),
(10, 10, 1, 'trialing', '2026-04-02 00:00:00', '2026-04-16 00:00:00', NULL,             '2026-04-02 16:00:00', '2026-04-16 16:00:00'),
(11, 11, 4, 'active',   '2025-11-01 00:00:00', '2026-11-01 00:00:00', 'sub_5jKkL9yza', NULL, NULL),
(12, 12, 2, 'cancelled','2024-06-20 00:00:00', '2024-07-20 00:00:00', 'sub_3mNnO0bcd', NULL, NULL);

INSERT INTO user (user_id, tenant_id, email, password_hash, first_name, last_name, role, is_active, email_verified, last_login_at, mfa_enabled) VALUES
(1,  1,  'alice@acmecorp.com',        '$2b$12$xK9mP3nQrS7vW1uY2tA4eO', 'Alice',   'Robertson', 'owner',  1, 1, '2026-04-05 14:22:00', 1),
(2,  1,  'bob@acmecorp.com',          '$2b$12$yL0nQ4oRsT8wX2vZ3uB5fP', 'Bob',     'Martinez',  'admin',  1, 1, '2026-04-04 09:10:00', 0),
(3,  1,  'carol@acmecorp.com',        '$2b$12$zM1oR5pStU9xY3wA4vC6gQ', 'Carol',   'Singh',     'member', 1, 1, '2026-04-03 16:45:00', 0),
(4,  2,  'james@techflow.io',         '$2b$12$aN2pS6qTuV0yZ4xB5wD7hR', 'James',   'Hargreaves','owner',  1, 1, '2026-04-06 08:00:00', 1),
(5,  2,  'emma@techflow.io',          '$2b$12$bO3qT7rUvW1zA5yC6xE8iS', 'Emma',    'Blackwood', 'admin',  1, 1, '2026-04-05 11:30:00', 1),
(6,  3,  'raj@greenvault.ca',         '$2b$12$cP4rU8sVwX2aB6zD7yF9jT', 'Raj',     'Krishnan',  'owner',  1, 1, '2026-04-06 07:15:00', 1),
(7,  4,  'sarah@nova-retail.com.au',  '$2b$12$dQ5sV9tWxY3bC7aE8zG0kU', 'Sarah',   'Thompson',  'owner',  1, 1, '2026-04-04 23:00:00', 0),
(8,  5,  'dr.chen@healthplus.com',    '$2b$12$eR6tW0uXyZ4cD8bF9aH1lV', 'Michael', 'Chen',      'owner',  1, 1, '2026-04-01 13:00:00', 1),
(9,  7,  'frank@buildright.com',      '$2b$12$fS7uX1vYzA5eE9cG0bI2mW', 'Frank',   'O\'Brien',  'owner',  1, 1, '2026-04-05 18:30:00', 0),
(10, 8,  'li.wei@fastfreight.sg',     '$2b$12$gT8vY2wZaB6fF0dH1cJ3nX', 'Li',      'Wei',       'owner',  1, 1, '2026-04-06 02:45:00', 1),
(11, 11, 'admin@skynet-erp.com',      '$2b$12$hU9wZ3xAbC7gG1eI2dK4oY', 'David',   'Kowalski',  'owner',  1, 1, '2026-04-06 11:00:00', 1),
(12, 6,  'hello@mediaspark.de',       '$2b$12$iV0xA4yBcD8hH2fJ3eL5pZ', 'Anna',    'Becker',    'owner',  1, 0, '2026-04-06 08:35:00', 0);

INSERT INTO invoice (invoice_id, invoice_number, tenant_id, sub_id, status, subtotal, tax_amount, total_amount, amount_paid, due_date, paid_at, period_start, period_end) VALUES
(1,  'INV-2026-0001', 1,  1,  'paid', 249.00, 19.92, 268.92, 268.92, '2026-03-20', '2026-03-18 14:30:00', '2026-03-15 00:00:00', '2026-04-15 00:00:00'),
(2,  'INV-2026-0002', 2,  2,  'paid', 99.00,  7.92,  106.92, 106.92, '2026-03-27', '2026-03-25 10:15:00', '2026-03-22 00:00:00', '2026-04-22 00:00:00'),
(3,  'INV-2026-0003', 3,  3,  'paid', 4999.00,399.92,5398.92,5398.92,'2026-01-15', '2026-01-12 09:00:00', '2026-01-10 00:00:00', '2027-01-10 00:00:00'),
(4,  'INV-2026-0004', 4,  4,  'paid', 99.00,  7.92,  106.92, 106.92, '2026-03-10', '2026-03-08 05:00:00', '2026-03-05 00:00:00', '2026-04-05 00:00:00'),
(5,  'INV-2026-0005', 5,  5,  'open', 249.00, 19.92, 268.92, 0.00,   '2026-03-23', NULL,                  '2026-02-18 00:00:00', '2026-03-18 00:00:00'),
(6,  'INV-2026-0006', 7,  7,  'paid', 99.00,  7.92,  106.92, 106.92, '2026-03-17', '2026-03-15 20:00:00', '2026-03-12 00:00:00', '2026-04-12 00:00:00'),
(7,  'INV-2025-0042', 11, 11, 'paid', 4999.00,399.92,5398.92,5398.92,'2025-11-06', '2025-11-04 11:00:00', '2025-11-01 00:00:00', '2026-11-01 00:00:00'),
(8,  'INV-2025-0031', 8,  8,  'paid', 899.00, 71.92, 970.92, 970.92, '2025-12-06', '2025-12-04 04:00:00', '2025-12-01 00:00:00', '2026-12-01 00:00:00');

INSERT INTO usage_record (tenant_id, metric_name, quantity, period_date) VALUES
(1, 'api_calls',     45200, '2026-04-05'),
(1, 'active_users',  3,     '2026-04-05'),
(1, 'storage_gb',    12,    '2026-04-05'),
(2, 'api_calls',     8700,  '2026-04-05'),
(2, 'active_users',  5,     '2026-04-05'),
(3, 'api_calls',     92300, '2026-04-05'),
(3, 'active_users',  28,    '2026-04-05'),
(4, 'api_calls',     3200,  '2026-04-05'),
(5, 'api_calls',     18900, '2026-04-05'),
(7, 'api_calls',     6100,  '2026-04-05'),
(8, 'api_calls',     15400, '2026-04-05'),
(11,'api_calls',     87600, '2026-04-05'),
(11,'active_users',  142,   '2026-04-05');
