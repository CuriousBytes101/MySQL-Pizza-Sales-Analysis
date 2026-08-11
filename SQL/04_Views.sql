-- --------------------------------------------------------
-- Project : Dominos Pizza Sales SQL
-- File : 04_Views.sql
-- Purpose : Create Views for Business Analysis
-- --------------------------------------------------------

-- ORDER AND PIZZA INFORMATION VIEW

CREATE VIEW PizzaInfo AS
SELECT p.pizza_id,p.size,p.price,pt.name,pt.category
FROM Pizzas p
JOIN Pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id;

SELECT * FROM PizzaInfo;

CREATE VIEW OrderPizzaInfo AS
SELECT o.order_id,o.order_date,pt.name,od.quantity
FROM Orders o
JOIN Order_details od
ON o.order_id = od.order_id
JOIN Pizzas p
ON od.pizza_id = p.pizza_id
JOIN Pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id;

SELECT * FROM OrderPizzaInfo;

-- -- PIZZA SALES SUMMARY VIEW

CREATE VIEW PizzaSalesSummary AS
SELECT pizza_id,SUM(quantity) AS Total_Pizzas
FROM Order_details
GROUP BY pizza_id;

SELECT * FROM PizzaSalesSummary;
