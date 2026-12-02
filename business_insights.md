# ShopPulse – Business Insights

## Project Overview
ShopPulse is a retail business analysis project using MySQL.
It analyzes sales, product performance, customer purchases,
payment status, and product returns.

## Dataset
- Dataset type: Synthetic sample retail data
- Customers: 10
- Products: 10
- Orders: 15
- Order Items: 23
- Payments: 15
- Returns: 5

## Key Business Insights

### 1. Monthly Sales
- Successful orders: 12
- Items sold: 30
- Total revenue: ₹25,370
- Sales period: June 2025

### 2. Customer Retention
Repeat customers identified:
- Arun Kumar: 3 orders
- Priya Sharma: 2 orders
- Rahul Raj: 2 orders

These customers made multiple successful purchases.

### 3. Payment Analysis
- UPI generated ₹15,579 in successful payments.
- Net Banking generated ₹4,296.
- Card payments included failed and pending transactions.

### 4. Product Returns
- Total refund amount: ₹4,694
- Backpack had the highest refund amount: ₹1,099.
- Bluetooth Headphones refund: ₹1,499.

### 5. Profit Leakage
The Backpack had:
- Gross profit before refunds: ₹898
- Refund amount: ₹1,099
- Estimated profit after refunds: -₹201

This indicates a potential product-level loss in the sample data.

### 6. Product Sales
Office Chair had zero successful quantity sold
in the sample dataset.

## SQL Concepts Used
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- SUM, COUNT and AVG
- INNER JOIN and LEFT JOIN
- CASE and COALESCE
- Subqueries

## Conclusion
ShopPulse demonstrates how SQL can help identify
sales performance, repeat customers, payment issues,
product returns, and potential profit leakage.

All findings are based on synthetic sample data and
should not be treated as real business results.