select * from customers;
select * from sales;
select * from product;
select count(distinct order_id) from sales;
select count(distinct Customer_ID) from customers;

-- 1.What is the total revenue, total number of orders, and total quantity of products sold?

SELECT CEIL(SUM(Total_Amount)) AS total_revenue,
SUM(Quantity) AS quantity_sold, COUNT(DISTINCT order_id) as total_orders 
FROM sales ;

-- 2. generate monthly revenue.

SELECT MONTHNAME(order_date) AS month_name,ROUND(SUM(Total_Amount)) AS TOTAL_BY_MONTH
FROM sales 
GROUP BY MONTHNAME(order_date),MONTH(order_date)
ORDER BY MONTH(order_date);
-- 3. Which payment modes are most frequently used by customers, and how much revenue does each generate?
SELECT Payment_Mode,ceil(SUM(Total_Amount)) AS Revenue , COUNT(*) AS total_count 
FROM sales
GROUP BY Payment_Mode
ORDER BY total_count DESC;

-- 4. Which are the top 10 best-selling products based on quantity sold and revenue generated?
SELECT P.Product_name,round(SUM(s.Total_amount) ) AS total_by_product
FROM product p INNER JOIN sales s
ON p.Product_ID = s.Product_ID
GROUP BY p.Product_ID
ORDER BY total_by_product DESC LIMIT 10;
-- 5. Which product categories and brands contribute the most to total revenue?
SELECT p.category,p.brand, round(SUM(s.total_amount)) AS total_revenue_by_category 
FROM product p
INNER JOIN sales s
ON p.Product_ID = s.Product_ID
GROUP BY category ,Brand
ORDER BY total_revenue_by_category DESC;

-- 6. What is the average rating per product?
SELECT Product_Name, AVG(Avg_Rating) AS average_rating FROM product 
GROUP BY Product_Name
ORDER BY Product_Name;

-- 7. Who are the top 10 customers based on total spending?
WITH cte AS (SELECT c.customer_id,c.Customer_Name,SUM(s.Total_amount) AS Per_Cust_Spend
FROM customers c
INNER JOIN sales s
ON s.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID)
SELECT CUSTOMER_ID,CUSTOMER_NAME ,Per_Cust_Spend ,
DENSE_RANK() OVER(ORDER BY Per_Cust_Spend DESC ) AS cust_rank FROM cte;

-- 8. Which customer tiers contribute the most to overall revenue?
SELECT c.customer_tier,round(SUM(s.total_amount)) AS Revenue
FROM customers c
JOIN sales s
ON c.Customer_ID = s.Customer_ID
GROUP BY customer_tier
ORDER BY Revenue DESC;
-- 9. Which cities and states generate the highest revenue?
SELECT c.state,c.city,round(SUM(s.total_amount)) AS revenue_by_city
FROM customers c
JOIN sales s
ON c.Customer_ID = s.Customer_ID
GROUP BY state,city
ORDER BY revenue_by_city DESC;

-- 10. what is the average delivery time?
SELECT round(AVG(datediff(delivery_date,order_date))) AS Average_days FROM sales;

-- 11. Find customers whose total spent is greater than average spent of all customers.
SELECT * FROM customers 
WHERE Total_Spent > (SELECT AVG(Total_Spent) FROM customers);