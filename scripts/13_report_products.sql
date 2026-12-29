/*
=================================================================================================================
Product Report
=================================================================================================================
Purpose:
	- This report consolidates key product metrics and behaviours

Highlights:
	1. Gathers essential fields such as product name, category, subcategory, and cost. 
    2. Segments products by revenue to identify High-Performers, Mid-Range, or Low-Performers. 
    3. Aggregates product-level metrics:
		- total orders
        - total sales
        - total quantity sold
        - total customers (unique)
        - lifespan (in months)
	4. Calculates valuable KPIs:
		- recency (months since last sale)
        - average order revenue (AOR)
        - average monthly revenue
==================================================================================================================
*/
-- =============================================================================
-- Create Report: gold.report_products
-- =============================================================================
DROP VIEW IF EXISTS dw_gold.report_products;
CREATE VIEW dw_gold.report_products AS
WITH base_query AS (
/*----------------------------------------------------------------------------------------------------------------
1) Base Query: Retrieves core columns from tables
-------------------------------------------------------------------------------------------------------------------*/
SELECT 
	p.product_key,
	p.product_number,
	p.product_name,
	p.category,
	p.subcategory,
	p.cost,
	f.order_date,
	f.customer_key,
	f.sales_amount,
	f.quantity
FROM
dim_products p
LEFT JOIN fact_sales f
ON p.product_key = f.product_key
WHERE f.order_date IS NOT NULL
)

, product_aggregations AS (
/*---------------------------------------------------------------------------------------------------------
2) Product Aggregations: Summarises key metrics at the product level
------------------------------------------------------------------------------------------------------------*/
SELECT
	product_key,
	product_number,
	product_name,
	category,
	subcategory,
	cost,
	COUNT(DISTINCT product_key) AS total_orders,
	SUM(sales_amount) AS total_sales,
	SUM(quantity) AS total_quantity_sold,
	COUNT(DISTINCT customer_key) AS total_unique_customers,
	MAX(order_date) AS last_sales_date,
	TIMESTAMPDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan,
	ROUND(AVG(sales_amount / NULLIF (quantity, 0)),1) AS avg_selling_price
FROM
base_query
GROUP BY
product_key,
product_number,
product_name,
category,
subcategory,
cost
)

SELECT
	product_key,
	product_number,
	product_name,
	category,
	subcategory,
	cost,
	total_orders,
	last_sales_date,
	CASE WHEN total_sales > 50000 THEN 'High-Performer'
		 WHEN total_sales >= 10000 THEN 'Mid-Range'
		 ELSE 'Low-performer' 
	END AS product_segment,
	total_sales,
	total_quantity_sold,
	total_unique_customers,
	lifespan,
	TIMESTAMPDIFF(MONTH, last_sales_date, NOW()) AS recency_in_months,
	-- Average order revenue (AOR)
	CASE WHEN total_orders = 0 THEN 0
		 ELSE total_sales / total_orders
	END AS avg_order_revenue,
	-- Average monthly revenue 
	CASE WHEN lifespan = 0 THEN total_sales
		 ELSE total_sales / lifespan
	END avg_monthly_revenue
FROM
product_aggregations;