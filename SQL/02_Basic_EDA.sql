-- -------------------------------------------------------
-- Project : Dominos Pizza Sales SQL
-- File    : 02_Basic_EDA.sql
-- Purpose : Perform Basic Exploratory Data Analysis
-- -------------------------------------------------------

USE DominosDB;

-- -------------------------------------------------------
-- CHECK TYPE OF DATA IN EACH TABLE
-- -------------------------------------------------------

SHOW Tables;

SELECT * FROM Orders LIMIT 10;

SELECT * FROM Order_details LIMIT 10;

SELECT * FROM Pizzas LIMIT 10;

SELECT * FROM Pizza_types LIMIT 10;

-- -------------------------------------------------------
--  CHECK NUMBER OF RECORDS IN EACH TABLE
-- -------------------------------------------------------


SELECT COUNT(*) AS Total_Orders FROM Orders;

SELECT COUNT(*) AS Total_Order_Details FROM Order_details;

SELECT COUNT(*) AS Total_Pizzas FROM Pizzas;

SELECT COUNT(*) AS Total_Pizza_Type FROM Pizza_types;


-- -------------------------------------------------------
-- CHECK DATE RANGE OF ORDERS
-- -------------------------------------------------------

-- Find the first and last order dates
SELECT MIN(order_date) AS First_Order_Date,
MAX(order_date) AS Last_Order_Date
FROM Orders;

-- -------------------------------------------------------
-- CHECK AVAILABLE PIZZA UNIQUE NAME,CATEGORY,SIZE
-- -------------------------------------------------------


SELECT DISTINCT name
FROM Pizza_Types;

SELECT DISTINCT category
FROM Pizza_Types;

SELECT DISTINCT size 
FROM Pizzas ;

-- -------------------------------------------------------
-- CHECK NUMBER OF PIZZA TYPES BY CATEGORY
-- -------------------------------------------------------

SELECT
    category,
    COUNT(*) AS Pizza_Type_Count
FROM Pizza_types
GROUP BY category
ORDER BY Pizza_Type_Count DESC;


-- -------------------------------------------------------
-- CHECK PRICE RANGE OF PIZZAS
-- -------------------------------------------------------

SELECT
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    ROUND(AVG(price), 2) AS Average_Price
FROM Pizzas;


-- -------------------------------------------------------
-- CHECK ORDER QUANTITY DISTRIBUTION
-- -------------------------------------------------------

SELECT
    quantity,
    COUNT(*) AS Order_Detail_Count
FROM Order_details
GROUP BY quantity
ORDER BY quantity;


-- -------------------------------------------------------
-- CHECK NULL VALUES
-- -------------------------------------------------------

SELECT
    SUM(order_id IS NULL) AS Null_Order_ID,
    SUM(order_date IS NULL) AS Null_Order_Date,
    SUM(order_time IS NULL) AS Null_Order_Time
FROM Orders;





