[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-analytics-project)
# mysql-exploratory-data-analysis-project

## Objective
To develop MySQL-based analytics to deliver detailed insights into customer behaviour, product performance and sales trends. 

---
### Exploratory Data Analyses (EDA):
---

- **Database exploration**: explores the structure of the database, including the list of tables and their schemas and columns, and metadata for contents in specific tables. [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/01_database_exploration.sql)

- **Dimension exploration**: explores the structure of dimension tables. *MySQL Functions Used: DISTINCT, ORDER BY* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/02_dimensions_exploration.sql)

**Example question**: Retrieve the list of unique countries from which customers originate.

- **Date exploration**: determines the temporal boundaries of key data points and to understand the range of historical data. *MySQL Functions Used: MIN(), MAX(),TIMESTAMPDIFF()* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/03_date_range_exploration.sql)

**Example question**: Find the youngest and oldest customer based on birthdate.

- **Measures exploration**: calculates metrics (e.g., totals, averages) for quick insights. *MySQL Functions Used: COUNT(), SUM(), AVG()* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/04_measures_exploration.sql) 

**Example question**: Find the total number of customers that has placed an order.

- **Magnitude exploration**: Aggregation. Group results by specific dimensions and for understanding data distribution across categories. *MySQL Functions Used: SUM(), COUNT(), AVG(). Clauses: GROUP BY, ORDER BY* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/05_magnitude_analysis.sql)

**Example question**:  What is the total revenue generated for each category?

- **Ranking exploration**: ranks items (e.g., products, customers) based on performance or other metrics and to identify top performers or laggards. *Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), LIMIT. Clauses: GROUP BY, ORDER BY. Rank()+GROUP BY* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/06_ranking_analysis.sql)

**Example question**: Find the top 10 customers who have generated the highest revenue.

---
### Advance analytics:
---

- **Change-over-time**: to track trends, growth, and changes in key metrics(e.g. total sales, customer count, total quantity sold) over time. *Date Functions: DATE_FORMAT(); Aggregate Functions: SUM(), COUNT(), AVG()* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/07_change_over_time_analysis.sql)

- **Cumulative analysis**: to calculate running totals or moving averages for key metrics. [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/08_cumulative_analysis.sql)

- **Performance analysis** (Year-Over-Year, Month-Over-Month): to measure the performance of products, customers, or regions over time. Compare metrics with those in previous year and with the average across years. *MySQL Functions Used: LAG(), AVG()+OVER(), CASE WHEN* [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/09_performance_analysis.sql)

- **Part-to-whole analysis**: to compare performance or metrics across dimensions or time periods, useful for A/B testing or regional comparisons. [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/11_part_to_whole_analysis.sql)

Example question: Which categories contribute the most to overall sales?

- **Data segmentation**: to group data into meaningful categories for targeted insights (For customer segmentation, product categorization, or regional analysis.) [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/10_data_segmentation.sql)

---
### Report generation:
---

__1. Customer Report__ [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/12_report_customers.sql) (Table name: dw_gold.report_customers)

**Purpose**:  
    - This report consolidates key customer metrics and behaviors  

**Highlights**:  
1. Gathers essential fields such as names, ages, and transaction details.  
2. Segments customers into categories (VIP, Regular, New) and age groups.  
3. Aggregates customer-level metrics:  
	   - total orders  
	   - total sales  
	   - total quantity purchased  
	   - total products  
	   - lifespan (in months)  
4. Calculates valuable KPIs:  
	    - recency (months since last order)  
		- average order value  
		- average monthly spend  

__2. Product Report__ [See MySQL script](https://github.com/ntani25/sql-exploratory-data-analysis-project/blob/main/scripts/13_report_products.sql) (Table name: dw_gold.report_products)

**Purpose**:  
    - This report consolidates key product metrics and behaviors.  

**Highlights**:  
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
       - average order revenue (AOR)  (for each order, sale_amount/quantity)  
       - average monthly revenue  

---

## License

This project is licensed under the [MIT License](LICENSE). You are free to use, modify, and share this project with proper attribution.

---
## About Me

Hi there! I'm **Suh Nsutebu Ntani**. I am a Clinical Pharmacist, Researcher, and Data Analyst passionate about developing skills to become a Data Scientist!
