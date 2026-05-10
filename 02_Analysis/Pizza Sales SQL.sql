--Total Revenue
SELECT SUM(total_price) AS TotalPrice
FROM dbo.sales

--Average Order Value
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS Average_Order_Value
FROM sales

--Total Pizza sold
SELECT SUM(quantity) AS Pizza_SOLD
FROM sales

--Total Orders placed
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM sales

--Average Pizza per order 
SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS Avg_pizza_perOrder
FROM sales

--Daily trend for total orders
SELECT DATENAME(DW, order_date) AS order_day, COUNT(DISTINCT order_id) AS Total_orders
FROM sales
GROUP BY DATENAME(DW, order_date)


--Hourly trend for Total orders
SELECT DATENAME(MONTH, order_date) AS Month_Name, COUNT(DISTINCT order_id) AS Total_orders
FROM sales
GROUP BY DATENAME(MONTH, order_date)
ORDER BY Total_orders DESC


--Percentage of sales by pizza category
SELECT pizza_category, SUM(total_price) AS total_sales ,SUM(total_price) * 100 / (SELECT SUM(total_price) FROM sales WHERE MONTH(order_date) = 1) AS PCT
FROM sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_category
ORDER BY total_sales DESC


--Percentage of sales by pizza size
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_sales ,CAST(SUM(total_price) * 100 / 
(SELECT SUM(total_price) FROM sales WHERE DATEPART(quarter,order_date) = 1) AS DECIMAL(10,2)) AS PCT
FROM sales
WHERE DATEPART(quarter,order_date) = 1
GROUP BY pizza_size
ORDER BY PCT DESC


--Top 5 Best seller by Revenue
SELECT TOP 5 pizza_name, CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue
FROM sales
GROUP BY pizza_name
ORDER BY SUM(total_price) DESC 


--Bottom 5 worst seller by Revenue
SELECT TOP 5 pizza_name, CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Revenue
FROM sales
GROUP BY pizza_name
ORDER BY SUM(total_price) ASC 


--Top 5 Best seller by total quality
SELECT TOP 5 pizza_name, CAST(SUM(quantity) AS DECIMAL(10,2)) AS Total_quantity
FROM sales
GROUP BY pizza_name
ORDER BY Total_quantity DESC 


--Bottom 5 worst seller by total quality
SELECT TOP 5 pizza_name, CAST(SUM(quantity) AS DECIMAL(10,2)) AS Total_quantity
FROM sales
GROUP BY pizza_name
ORDER BY Total_quantity ASC


--Top 5 Best seller by order_id
SELECT TOP 5 pizza_name, CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Total_orders
FROM sales
GROUP BY pizza_name
ORDER BY Total_orders DESC


--Bottom 5 worst seller by order_id
SELECT TOP 5 pizza_name, CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS Total_orders
FROM sales
GROUP BY pizza_name
ORDER BY Total_orders DESC






