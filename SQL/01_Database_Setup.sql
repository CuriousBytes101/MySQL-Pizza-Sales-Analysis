-- =====================================================
-- Project : Dominos Pizza Sales SQL
-- File    : 01_Database_and_Tables.sql
-- Purpose : Create database and tables
-- =====================================================

-- =====================================================
-- CREATE DATABASE
-- =====================================================

CREATE DATABASE IF NOT EXISTS DominosDB;

USE DominosDB;


-- =====================================================
-- CREATE ORDERS TABLE
-- =====================================================

CREATE TABLE Orders
(
   order_id INT NOT NULL,
   order_date DATE NOT NULL,
   order_time TIME NOT NULL,

   PRIMARY KEY(order_id)
);


-- =====================================================
-- CREATE ORDER_DETAILS TABLE
-- =====================================================

CREATE TABLE Order_details
(
   order_details_id INT NOT NULL,
   order_id INT NOT NULL,
   pizza_id TEXT NOT NULL,
   quantity INT NOT NULL,

   PRIMARY KEY(order_details_id)
);

-- =====================================================
-- IMPORTED TABLES
-- =====================================================

-- Pizzas and Pizza_types tables were imported
-- directly from Excel into MySQL.

-- Data for Orders and Order_details was also
-- imported from Excel after creating the tables.

SHOW Tables;