CREATE DATABASE sql_project_p2;


DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales
            (
                transaction_id INT PRIMARY KEY,	
                sale_date DATE,	 
                sale_time TIME,	
                customer_id	INT,
                gender	VARCHAR(15),
                age	INT,
                category VARCHAR(15),	
                quantity	INT,
                price_per_unit FLOAT,	
                cogs	FLOAT,
                total_sale FLOAT
            );
ALTER TABLE retail_sales MODIFY sale_date VARCHAR(20) ;
ALTER TABLE retail_sales MODIFY sale_time VARCHAR(20);
ALTER TABLE retail_sales MODIFY age VARCHAR(20);
INSERT IGNORE INTO retail_sales VALUES (transaction_id, sale_date, sale_time, customer_id, gender, age, category, quantity, price_per_unit,
cogs, total_sale);
ALTER TABLE retail_sales
MODIFY quantity INT NULL;
ALTER TABLE retail_sales
MODIFY price_per_unit INT NULL;
ALTER TABLE retail_sales
MODIFY cogs INT NULL;
ALTER TABLE retail_sales
MODIFY total_sale INT NULL;

UPDATE retail_sales
SET sale_date = STR_TO_DATE(sale_date, '%m/%d/%Y');

UPDATE retail_sales
SET sale_date = STR_TO_(sale_date, '%m/%d/%Y');
ALTER TABLE retail_sales MODIFY sale_date DATE;
UPDATE retail_sales
SET sale_time = STR_TO_DATE(sale_time, '%h:%i:%s %p');

ALTER TABLE retail_sales MODIFY sale_time time;

ALTER TABLE retail_sales MODIFY age INT;

select * from retail_sales;

UPDATE retail_sales
SET age = NULL
WHERE age = '';

ALTER TABLE retail_sales
MODIFY age INT;

-- Data Cleaning 

SELECT * FROM retail_sales
WHERE 
    transaction_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

DELETE FROM retail_sales
WHERE 
    transaction_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;
    
-- Data Exploration

-- How many sales we have?
SELECT COUNT(*) as total_sale FROM retail_sales;

-- How many uniuque customers we have ?

SELECT COUNT(DISTINCT customer_id) as total_sale FROM retail_sales;

SELECT DISTINCT category FROM retail_sales;


-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'?
select * from retail_sales
where sale_date = '2022-11-05';

-- Q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than or equal to 4 in the month of Nov-2022?
select * from retail_sales
where category = 'clothing' and quantity >= 4 and sale_date between '2022-11-01' and '2022-11-30';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category?
select category, sum(total_sale) as net_sales, count(*) as total_orders
from retail_sales 
group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select avg(age) , category
from retail_sales
where category = 'Beauty'
group by category;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales
where total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category, gender, count(transaction_id) as Total_no_of_Trasactions
from retail_sales
group by gender, category order by 1;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

WITH monthly_sales AS (
    SELECT 
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        SUM(total_sale) AS total_sales
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
)

SELECT year, month, total_sales
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY year ORDER BY total_sales DESC) AS rn
    FROM monthly_sales
) t
WHERE rn = 1;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id, max(total_sale) as highest_sales
from retail_sales
group by customer_id
limit 5 ;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select count(distinct customer_id) as unique_customers , category 
from retail_sales
group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
select case
		when hour(sale_time)< 12 then 'Morning'
        when hour(sale_time) between 13 and 17 then 'Afternoon'
        else 'Evening'
	end as shift,
	count(*) as total_orders
from retail_sales
group by shift
order by total_orders desc;



















