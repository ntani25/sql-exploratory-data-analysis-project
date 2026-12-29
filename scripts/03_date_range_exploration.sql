/*
========================================================================================
Date Renge Exploration
========================================================================================
Purpose:
	- To determine the temporal boundaries of key data points. 
    - To explore the range of historical data. 
    
MySQL functions Used:
	- MIN(), MAX(), TIMESTAMPDIFF()
    ====================================================================================
*/

-- Determine the first and last order date and the total duration in months

SELECT 
	MIN(order_date) first_order_date,
	MAX(order_date) last_order_date,
	TIMESTAMPDIFF(month, MIN(order_date), MAX(order_date)) AS order_range_months
FROM
dw_gold.fact_sales;

-- Find the youngest and oldest customer based on birthdate

SELECT
	MIN(birth_date) oldest_birthdate,
	TIMESTAMPDIFF(year, MIN(birth_date), NOW()) oldest_age,
	MAX(birth_date) youngest_birthdate,
	TIMESTAMPDIFF(year, MAX(birth_date), NOW()) youngest_age
FROM
dw_gold.dim_customers;