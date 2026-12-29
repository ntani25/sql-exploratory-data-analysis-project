/*
===============================================================================================
Dimensions Epxloration
===============================================================================================
Purpose:
	- To explore the structure of dimension tables.
SQL FUnctions used:
	- DISTINCT
    - ORDER BY
================================================================================================
*/

-- Retrieve a list of unique countries from which customers originate

SELECT DISTINCT 
	country
FROM
dw_gold.dim_customers;

-- Retrieve a list of unique categories, subcategories, and products. 

SELECT DISTINCT 
	category, 
	subcategory, 
	product_name
FROM
dw_gold.dim_products
ORDER BY 1,2,3;