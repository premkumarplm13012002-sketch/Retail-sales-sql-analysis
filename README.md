# Retail-sales-sql-analysis
MySQL project with 50 queries on a retail sales dataset, covering filtering, aggregation, joins, subqueries, window functions, CTEs, views and triggers.

Retail Sales SQL Analysis

A MySQL project that analyses a retail sales table through 50 progressively harder queries, from basic filtering to advanced analytics.

What's covered
Data preparation: Converting sale_date from text to proper dates, replacing NULLs (payment method, total amount, customer type)
Basic queries: Filtering by payment method, location and category, sorting, DISTINCT, date ranges
Aggregations: Total revenue, average sale, min/max, sales by location, category and payment method, GROUP BY and HAVING
Subqueries: Sales above average, second-highest amount, products and stores compared with their own averages
Joins: INNER, LEFT and RIGHT joins with a store_details table (manager, store name, head office), including stores with no sales
Views: high_value_sales for sales above 10,000
Window functions and CTEs: ROW_NUMBER, RANK, DENSE_RANK, running totals, top 3 stores and top 5 products by revenue
Customer analysis: Customers who bought both Electronics and Clothing, and customers who paid only by COD
Trigger: Checks that total_amount = quantity × price before a sale is inserted
Tables used
Table	Purpose
retail	Main sales data
store_details	Store manager, name, head office and email
customer_order, cus_order	Sample tables for the customer questions

Tools
MySQL
