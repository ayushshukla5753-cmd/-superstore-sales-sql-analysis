# Superstore Sales & Profitability Analysis (SQL)

SQL analysis of the Superstore retail dataset (9,994 order line items) to understand sales, profit and the effect of discounts across categories, regions and customer segments.

## Dataset

- **File:** `SampleSuperstore.csv`
- **Size:** 9,994 rows, 13 columns
- **Columns:** ship mode, segment, country, city, state, postal code, region, category, sub-category, sales, quantity, discount, profit

## Tools

- SQL (PostgreSQL)
- Concepts used: `SUM`, `COUNT`, `AVG`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`

## Key Findings

| Metric | Result |
|---|---|
| Total sales | $2.30M |
| Total profit | $286K |
| Overall profit margin | 12.47% |
| Most profitable category | Technology (about $145K profit) |
| Lowest-margin category | Furniture (about 2.5% margin) |
| Discounts of 30% and above | Net losses |
| Discounts up to 20% | Profitable |

### Margin by category

| Category | Profit margin |
|---|---|
| Technology | 17.40% |
| Office Supplies | 17.04% |
| Furniture | 2.49% |

### Insight

Furniture brings in high sales (about $742K) but earns very little profit. Every discount level of 30% or more loses money, with a 70% discount losing about $40K in total. Capping discounts at 20% and reviewing Furniture pricing would protect profit.

## Questions Answered

1. What are the total sales, profit and quantity sold?
2. What is the overall profit margin?
3. Which category has the highest sales and the highest profit?
4. What is the profit margin of each category?
5. Which sub-category has the highest sales?
6. Which sub-categories make an overall loss?
7. Which region has the highest sales?
8. Which 10 states generate the most profit?
9. Which customer segment generates the most sales?
10. Which shipping mode is used most often?
11. What is the average discount in each category?
12. How does profit change at each discount level?

## Files

- `superstore_sql_analysis.sql`: table creation and all queries, with comments
- `SampleSuperstore.csv`: dataset

## How to Run

1. Create a database in PostgreSQL.
2. Run the `CREATE TABLE` statement from `superstore_sql_analysis.sql`.
3. Import `SampleSuperstore.csv` into the `orders` table (pgAdmin: right-click the table, Import/Export Data, header on).
4. Run the queries one by one.

## Author

**Ayush Shukla**
[LinkedIn](https://www.linkedin.com/in/iayushshukla) | [GitHub](https://github.com/ayushshukla5753-cmd)
