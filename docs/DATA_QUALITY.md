# Data Quality Report

Olist Lakehouse (Bronze → Silver → Gold). Bronze keeps the source files unchanged.

## Issues and actions

| Table | Issue | Rows | Action |
|---|---|---|---|
| orders | 5 date columns stored as text | all | Cast to timestamp |
| orders | Missing `order_approved_at` (14 of them delivered) | 160 | Kept as null |
| orders | Missing `order_delivered_carrier_date` (2 delivered) | 1,783 | Kept as null |
| orders | Missing `order_delivered_customer_date` (8 delivered) | 2,965 | Kept as null |
| orders | Delivered to customer before carrier handover | 23 | Kept, documented |
| order_items | Numbers and dates stored as text | all | Cast to int, decimal, timestamp |
| order_payments | Numbers stored as text | all | Cast to int, decimal |
| order_payments | 0 installments on a paid credit card | 2 | Set to 1 (assumption) |
| order_payments | Payment value 0 (6 voucher, 3 not_defined on canceled orders) | 9 | Kept |
| order_reviews | Score and dates stored as text | all | Cast to int, timestamp |
| order_reviews | Empty comment title / message (optional fields) | 87,656 / 58,247 | Kept |
| order_reviews | Repeated `review_id` | 814 | Kept |
| order_reviews | Older review for an order with several reviews | 551 | Excluded from Gold, logged in `silver.rejected_reviews` |
| products | Numbers stored as text; "lenght" typo in column names | all | Cast to int, renamed |
| products | Missing category | 610 | Set to `unknown` |
| products | Missing name length, description length, photos | 610 | Kept as null |
| products | Missing weight and dimensions | 2 | Kept as null |
| products | Weight = 0 | 4 | Kept, documented |
| products | Categories in Portuguese | all | English name added; untranslated ones keep the original |
| sellers | Inconsistent city names (typos, state suffixes, extra spaces, non-city values) | about 60 spellings | Standardized; unusable values set to `unknown` |
| geolocation | Latitude / longitude stored as text | all | Cast to double |
| geolocation | Exact duplicate rows | 261,831 | Moved to `silver.rejected_geolocation` |
| geolocation | Coordinates outside Brazil | 33 | Moved to `silver.rejected_geolocation` |
| geolocation | Duplicates found after city name cleaning | 17,838 | Moved to `silver.rejected_geolocation` |

No data issues required changes in `customers` or `category_translation`.

## Checks between layers (all passed)

- Row counts match Bronze → Silver for orders, order_items, order_payments, order_reviews, customers, products and sellers.
- Geolocation: 1,000,163 = 720,461 kept + 279,702 rejected.
- Row counts match Silver → Gold for order items, payments, customers, products and sellers.
- No nulls in the key columns of `fact_order_items` and `fact_reviews`.
- Referential integrity: no orphan rows.

## Known limitations

- A few seller cities hold a state name or "centro"; the real city is unknown.
- Spelling errors may remain in geolocation city names. No required report uses them.
