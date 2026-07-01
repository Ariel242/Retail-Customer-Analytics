# Retail Customer Analytics

A mini SQL business-analytics project built on a retail shopping dataset. The pipeline cleans and unifies two raw source tables into a single **customer-level table (`shop`)**, then runs a series of business analyses on top of it: customer segmentation & behavior, discount/promotion effectiveness, seasonal trends, and best-selling products.

## Data Model

Two raw tables (`table1`, `table2`) are joined on `Customer ID` into a view (`vw_shopping`), which is materialized into the final analysis table `shop` — one row per customer, combining demographics, purchase details, and behavioral attributes (subscription status, discounts/promo usage, review ratings, purchase frequency, etc).

## Pipeline

| File | Purpose |
|---|---|
| `shoppingDB.sql` | Raw source database (schema + data) |
| `01_eda.sql` | Initial exploration — row counts, nulls, keys/relations between source tables |
| `02_union - fullDB.sql` | Joins `table1` + `table2` into `vw_shopping` |
| `03_Data Quality Checks.sql` | Null/domain/range checks, duplicate detection, cross-field validation |
| `04_Basic _Analysis_by_Columns.sql` | Descriptive stats per column (age, gender, category, location, etc.) |
| `05_Customer_Segmentation&Behavior_Analysis.sql` | Revenue & spend breakdown by category, age group, gender, location, subscription, repeat purchases |
| `06_Effectiveness_Discounts&Promotions.sql` | Promo code / discount usage rates and their lift on purchase amount |
| `07_Seasonal Shopping Trends & Inventory Planning.sql` | Top-selling category per season, seasonal discount effectiveness |
| `08_Best-Selling Products & Consumer Preferences.sql` | Best sellers by season/gender/age group, color & size preferences |
| `09_Customer Segmentation Engine.sql` | Final customer-level query feeding the segmentation output |

## Business Questions Answered

- Which categories, age groups, and locations drive the most revenue?
- Do discounts and promo codes actually lift average spend?
- Which products sell best in each season, and how does that inform inventory planning?
- How does subscription status affect spend and repeat purchase behavior?

## Output

Query results were exported to CSV and visualized in Tableau (segmentation, discount effectiveness, seasonal trends, and an operations/sentiment matrix) — not included in this repo.

## Tools

MySQL (window functions, CTEs), Tableau for visualization.
