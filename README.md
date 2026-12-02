# ShopPulse – Retail Profit Leakage & Customer Retention Intelligence using SQL

## Project Overview
ShopPulse is a retail business analysis project built using MySQL. It analyzes sales performance, customer purchase behavior, payment status, product returns, and estimated profit after refunds.

The project demonstrates how SQL can be used to convert structured retail data into meaningful business insights.

## Objectives
- Analyze monthly sales and revenue.
- Identify repeat customers.
- Compare product-wise sales and gross profit.
- Analyze payment methods and payment status.
- Identify product returns and refund amounts.
- Detect potential product-level profit leakage.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL
- Visual Studio Code

## Database Tables
The database contains six tables:

| Table | Purpose |
|---|---|
| customers | Customer details |
| products | Product prices and stock |
| orders | Order information |
| order_items | Products purchased in each order |
| payments | Payment details and status |
| returns | Returned items and refund amounts |

## Key Findings
- June 2025 successful sales revenue: ₹25,370.
- 12 successful orders and 30 items sold.
- Repeat customers were identified using GROUP BY and HAVING.
- Total sample refunds: ₹4,694.
- Backpack had the highest refund amount in the sample.
- Office Chair had zero successful quantity sold.
- Product-level profit after refunds was calculated to identify potential profit leakage.

## SQL Concepts Demonstrated
SELECT, WHERE, ORDER BY, GROUP BY, HAVING, aggregate functions, INNER JOIN, LEFT JOIN, subqueries, CASE, and COALESCE.

## How to Run
1. Open MySQL Workbench.
2. Run `database/01_create_database.sql`.
3. Run `database/02_create_tables.sql`.
4. Run `database/03_insert_data.sql`.
5. Run queries from `database/04_analysis_queries.sql`.

Run the scripts in the order listed above.

## Dataset Disclaimer
This project uses synthetic sample retail data created for learning and demonstration. The findings are not based on a real company's confidential business records.

## Author
Kannika M
