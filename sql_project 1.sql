-- SQL Rerail Sales Analysis - P1
CREATE DATABASE sql_project_p2;
USE sql_project_p2;


-- create TABLE
CREATE TABLE retail_sales
		     (
                transactions_id INT PRIMARY KEY,
				sale_date DATE,
                sale_time TIME,
                customer_id INT,
                gender VARCHAR(15),
				age INT,
                category VARCHAR(15),
				quantiy INT,
                price_per_unit FLOAT,
                cogs FLOAT,
				total_sale FLOAT
              );
SELECT* FROM retail_sales
LIMIT 10;


SELECT 
    COUNT(*) 
FROM retail_sales;
-- DATA CLEANING
SELECT * FROM retail_sales
WHERE transactions_id IS NULL;

SELECT * FROM retail_sales
WHERE sale_date IS NULL;

SELECT * FROM retail_sales
WHERE sale_time IS NULL;

SELECT * FROM retail_sales
WHERE 
   transactions_id IS NULL
   OR
   sale_date IS NULL
   OR
   sale_time IS NULL
   OR
   quantiy IS NULL
   OR
   cogs IS NULL
   OR
   total_sale IS NULL;
   
   -- DATA EXPLORATION
   -- HOW MANY DATA SALES WE HAVE?
   SELECT COUNT(*) as total_sale FROM retail_sales;
   -- how many unique customers we have
  SELECT COUNT(DISTINCT customer_id) as total_sale FROM retail_sales;
  
  SELECT COUNT(DISTINCT category) as total_sale FROM retail_sales;
  
  -- data analysis or business analysis key problems and answer
  
  -- Q1 write a sql query to retrieve all columns for sales made on '2022-11-05'.
  
  SELECT *
  FROM retail_sales
  WHERE sale_date ='2022-11-05';
  
  -- Q2 write the sql query to retrieve all transaction where the category is 'clothing' and the quantity sold is more than 10 in the month of Nov-2022
  
  
  SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30'
  AND quantiy > 10;
 
 
 -- Q3 write a sql query to calculate the total sales(total_sale) for each category
 
 SELECT 
 category,
 SUM(total_sale) as net_sale
 FROM retail_sales 
 GROUP BY 1;
 
 -- Q4 WRITE A SQL QUERY TO FIND THE AVERAGE AGE OF CUSTOMERS WHO PURCHASED ITEMS FROM THE 'BEAUTY' CATEGORY
  
  SELECT 
  ROUND(AVG(age) ,2)as avg_age
  FROM retail_sales
  WHERE category = 'Beauty';
  
  -- Q5 Write a sql query to find all transactions where the total_sales is greater than 1000
  
  SELECT * FROM retail_sales
  WHERE total_sale >1000;
  
  -- Q6 write a sql query to find the total number of transactions (transaction_id) made by each gender in each category
  
  SELECT
  category,
  gender,
  COUNT(*) as total_trans
  FROM retail_sales
  GROUP BY
  category,
  gender;
  
  -- Q7 write a sql query calculate the average sale for each month. find out the beszt selling month in each year.
  
  SELECT 
 EXTRACT( YEAR FROM sale_date) as year,
 EXTRACT(MONTH FROM sale_date)as month,
ROUND( AVG(total_sale) ,2)as avg_sale
  FROM retail_sales
  GROUP BY 1,2
  ORDER BY 1,3 DESC;
  
  -- Q8  write a sql query to find the top 5 customers based on the highest total sales
  
  SELECT  
      customer_id,
      SUM(total_sale) as total_sales
  FROM retail_sales
  GROUP BY 1
  ORDER BY 2 desc
  LIMIT 5;
  
  
-- Q9 write a sql query to find the number of unique customers who purchased items from each category.

SELECT
      category,
      COUNT(customer_id) as cnt_unique_cs
  FROM retail_sales
  GROUP BY category;
  
  -- Q10 write a sql query to create each shift and numbers of orders (ex. morning <=12, afternoon between 12 & 17, evening > 17).
 SELECT
    CASE
        WHEN sale_time <= '12:00:00' THEN 'Morning'
        WHEN sale_time > '12:00:00' AND sale_time <= '17:00:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS number_of_orders
FROM retail_sales
GROUP BY shift;