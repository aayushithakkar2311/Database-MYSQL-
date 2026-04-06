# E-Commerce Store Database

MySQL schema for a small online retail store. Handles product catalogue, customer accounts, orders, and reviews.

## Tables

| Table | Description |
|-------|-------------|
| `categories` | Hierarchical product categories (supports parent/sub-categories) |
| `products` | Product catalogue with SKU, pricing, and inventory |
| `customers` | Customer accounts |
| `addresses` | Shipping/billing addresses (multiple per customer) |
| `orders` | Order headers with status tracking |
| `order_items` | Line items per order (price stored at time of purchase) |
| `reviews` | Product reviews with verified-purchase flag |

Also includes two views: `v_product_sales` and `v_customer_ltv`.

## How to Run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
mysql -u root -p ecommerce_db < queries.sql
```

## Sample Data

- 10 categories (with sub-categories for Electronics)
- 25 products across Electronics, Clothing, Home & Kitchen, Sports, Books
- 12 customers with addresses
- 22 orders (mix of delivered, shipped, processing, cancelled)
- 23 order items
- 13 product reviews

## Queries Included

- Monthly sales reports
- Top products by revenue
- Customer lifetime value
- RFM-style customer segmentation
- Product rating summaries
- Low stock alerts
- Margin analysis by product
- Repeat vs one-time buyer breakdown
