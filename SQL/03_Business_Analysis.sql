-- -------------------------------------------------------
-- Project : Dominos Pizza Sales SQL
-- File    : 03_Business_Analysis.sql
-- Purpose : Analyze Pizza Sales Data and Generate Business 
-- Insights
-- -------------------------------------------------------

USE DominosDB;

-- -------------------------------------------------------
-- OVERALL SALES ANALYSIS
-- -------------------------------------------------------

-- Calculate the total revenue generated from pizza sales.
SELECT ROUND(SUM(od.quantity * p.price),2) AS Total_Sales
FROM Order_details od
JOIN Pizzas p
ON od.pizza_id = p.pizza_id;   

-- Retrieve the total number of orders placed.
SELECT COUNT(order_id) AS Total_Orders
FROM Orders;   

-- How many pizzas were sold in total?
SELECT SUM(quantity) AS Total_pizzas
FROM Order_details;

-- -------------------------------------------------------
-- PRODUCT ANALYSIS
-- -------------------------------------------------------

-- Identify the highest-priced pizza.
SELECT PT.name,P.price
FROM Pizza_types PT
JOIN Pizzas P
ON PT.pizza_type_id = P.pizza_type_id
ORDER BY P.price DESC
LIMIT 1;   

-- Identify the most common pizza size ordered.

SELECT p.size,COUNT(od.Order_details_id) AS Order_count
FROM Pizzas p
JOIN Order_details od
ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY Order_count DESC
LIMIT 1;     

-- List the top 5 most ordered pizza types along with their quantities.
SELECT pt.name,SUM(od.quantity) AS Pizza_count
FROM Pizza_types pt
JOIN Pizzas p
ON pt.pizza_type_id = p.pizza_type_id
JOIN Order_details od
ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY Pizza_count DESC
LIMIT 5;   

-- -------------------------------------------------------
-- CATEGORY ANALYSIS
-- -------------------------------------------------------

-- Which pizza categories generate the highest revenue?
SELECT pt.category,SUM(p.price * od.quantity) as Total_revenue
FROM Pizza_types pt 
JOIN Pizzas p 
ON pt.pizza_type_id = p.pizza_type_id 
JOIN Order_details od 
ON od.pizza_id = p.pizza_id 
GROUP BY pt.category
ORDER BY Total_revenue DESC;

-- Which pizza types generate the highest revenue?

SELECT pt.pizza_type_id,SUM(p.price * od.quantity) as Total_revenue
FROM Pizza_types pt 
JOIN Pizzas p 
ON pt.pizza_type_id = p.pizza_type_id 
JOIN Order_details od 
ON od.pizza_id = p.pizza_id 
GROUP BY pt.pizza_type_id
ORDER BY Total_revenue DESC;

-- -------------------------------------------------------
-- TIME-BASED ANALYSIS
-- -------------------------------------------------------

-- Which month generated the highest revenue?
SELECT MONTHNAME(o.order_date) as Monthly,SUM(p.price * od.quantity) as Total_revenue
FROM Orders o
JOIN Order_details od
ON o.order_id = od.order_id
JOIN Pizzas p
ON od.pizza_id = p.pizza_id 
GROUP BY Monthly 
ORDER BY Total_revenue DESC
LIMIT 1 ;   

-- Which day of the week has the highest number of orders?
SELECT DAYNAME(order_date) as day_name ,COUNT(order_id) as Total_orders
FROM Orders
GROUP BY day_name
ORDER BY Total_orders DESC;  

-- Determine the distribution of orders by hour of the day.
SELECT HOUR(order_time)as hour_time,COUNT(order_id) as order_count
FROM Orders
GROUP BY hour_time;







