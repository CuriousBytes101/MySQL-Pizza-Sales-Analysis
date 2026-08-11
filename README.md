# Domino's Pizza Sales Analysis Using SQL

## Project Overview

This project analyzes Domino's pizza sales data using **MySQL** to identify key business trends and generate actionable insights related to revenue, orders, product performance, and customer ordering patterns.

The project focuses on **business analysis using SQL** rather than demonstrating every SQL concept.

---

## Objective

To analyze pizza sales data using SQL and identify key trends in **revenue, orders, product performance, and customer ordering patterns** to support better business decisions.

---

## Dataset

The dataset contains information about pizza orders, pizza details, prices, sizes, categories, and order quantities.

### Main Tables

* **Orders** – Order date, order time, and order ID
* **Order_details** – Order details, pizza ID, and quantity
* **Pizzas** – Pizza ID, size, price, and pizza type ID
* **Pizza_types** – Pizza type ID, pizza name, and category

---

## Tools & Technologies

* Excel (To import datasets)
* **MySQL**
* SQL
* GitHub

### SQL Concepts Used

* SELECT
* DISTINCT
* Aggregate Functions
* GROUP BY
* ORDER BY
* LIMIT
* JOINs
* Date & Time Functions
* SQL Views

---

## Analysis Performed

### Basic EDA

* Explored database tables and sample records
* Checked dataset size
* Identified order date range
* Analyzed unique pizza categories and sizes
* Examined pizza price characteristics

### Business Analysis

The project answers business questions related to:

#### Overall Sales

* What is the total revenue generated?
* How many orders were placed?
* How many pizzas were sold?

#### Product Analysis

* Which is the highest-priced pizza?
* What is the most common pizza size?
* What are the top 5 best-selling pizza types?

#### Revenue Analysis

* Which pizza categories generate the highest revenue?
* Which pizza types generate the highest revenue?

#### Time-Based Analysis

* Which month generated the highest revenue?
* Which day of the week has the highest number of orders?
* What is the distribution of orders by hour?

---

## SQL Views

Three reusable views were created to support analysis:

### `PizzaInfo`

Provides pizza details along with pizza name and category.

### `OrderPizzaInfo`

Combines order information with pizza name and quantity ordered.

### `PizzaSalesSummary`

Provides total pizzas sold for each pizza.

---

## Key Insights

The analysis helps identify:

* Overall sales and order performance
* Top-selling pizza products
* Highest-revenue pizza categories
* Highest-revenue pizza types
* Peak sales months
* High-demand days of the week
* Peak ordering hours
* Customer ordering patterns


## Conclusion

This project demonstrates how SQL can be used to transform raw pizza sales data into meaningful **business insights**. The analysis focuses on understanding sales performance, identifying high-performing products, and discovering customer ordering patterns that can help support data-driven business decisions.
