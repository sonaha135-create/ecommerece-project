# Superstore Sales Analysis — SQL + Power BI

## 📌 Project Overview

This project analyzes a Superstore e-commerce sales dataset to identify sales trends, customer segments, product performance, regional performance, and overall business insights.

The project uses **MySQL for data analysis and SQL queries** and **Microsoft Power BI for interactive dashboard visualization**.

The goal of this project is to transform raw sales data into meaningful business insights that can help understand revenue performance, customer behavior, product categories, and regional sales.

---

## 🎯 Objectives

* Analyze overall sales performance.
* Identify the best-performing product categories and sub-categories.
* Analyze sales across different regions and states.
* Understand customer segment performance.
* Analyze different shipping modes.
* Identify top-performing products.
* Calculate key business KPIs.
* Use SQL to perform data extraction and analysis.
* Build an interactive Power BI dashboard using the analyzed data.

---

## 🛠️ Tools & Technologies

* **MySQL** – Database creation, data storage, cleaning, and SQL analysis
* **SQL** – Data querying and business analysis
* **Microsoft Power BI** – Interactive dashboard and data visualization
* **Excel/CSV** – Dataset preparation and data source

---

## 📊 Dataset

The project uses the **Superstore Sales Dataset**, containing information about:

* Orders
* Customers
* Products
* Categories
* Sub-Categories
* Sales
* Quantity
* Discount
* Profit
* Shipping Mode
* Customer Segment
* Region
* State
* City

### Dataset Size

* Approximately **1,000+ records**
* Multiple business attributes related to sales, customers, products, and shipping

---

## 🗄️ SQL Analysis

The dataset was imported into MySQL and stored in a dedicated database.

### Database

```sql
CREATE DATABASE superstore_analysis;
USE superstore_analysis;
```

A table was created to store the Superstore data:

```sql
CREATE TABLE Superstore (
    ShipMode VARCHAR(50),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    PostalCode VARCHAR(20),
    Region VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);
```

---

## 🔎 SQL Analysis Performed

The following business questions were analyzed using SQL:

### 1. Total Sales

Calculated the total revenue generated from all orders.

```sql
SELECT SUM(Sales) AS Total_Sales
FROM Superstore;
```

### 2. Total Profit

Calculated the total profit generated.

```sql
SELECT SUM(Profit) AS Total_Profit
FROM Superstore;
```

### 3. Total Quantity Sold

```sql
SELECT SUM(Quantity) AS Total_Quantity
FROM Superstore;
```

### 4. Sales by Category

```sql
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Category
ORDER BY Total_Sales DESC;
```

### 5. Profit by Category

```sql
SELECT Category,
       SUM(Profit) AS Total_Profit
FROM Superstore
GROUP BY Category
ORDER BY Total_Profit DESC;
```

### 6. Sales by Region

```sql
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Region
ORDER BY Total_Sales DESC;
```

### 7. Sales by Customer Segment

```sql
SELECT Segment,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;
```

### 8. Sales by Sub-Category

```sql
SELECT SubCategory,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY SubCategory
ORDER BY Total_Sales DESC;
```

### 9. Top-Performing Products

```sql
SELECT ProductName,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY ProductName
ORDER BY Total_Sales DESC;
```

### 10. Sales by Shipping Mode

```sql
SELECT ShipMode,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY ShipMode
ORDER BY Total_Sales DESC;
```

---

## 📈 Power BI Dashboard

The SQL-analyzed data was connected to Power BI to create an interactive dashboard.

### Key KPIs

The dashboard includes important business KPIs such as:

* **Total Sales**
* **Total Profit**
* **Total Quantity**
* **Number of Orders**
* **Profit Margin**

### Dashboard Visualizations

The dashboard contains visualizations for:

* Sales by Category
* Profit by Category
* Sales by Region
* Sales by Segment
* Sales by Sub-Category
* Sales by Shipping Mode
* Top Products
* Regional/State performance

### Interactive Filters / Slicers

Users can interact with the dashboard using slicers such as:

* Region
* Category
* Sub-Category
* Segment
* Ship Mode

These slicers allow users to dynamically filter the dashboard and analyze different parts of the business.

---

## 💡 Key Business Insights

The analysis helps identify:

* Which categories generate the highest sales.
* Which categories contribute the most profit.
* Which regions perform better in terms of sales.
* Which customer segments generate the most revenue.
* Which sub-categories are strong or weak performers.
* Which shipping modes are most commonly used.
* Which products generate the highest sales.
* How sales and profitability vary across different regions.

> The exact values and rankings are available in the SQL queries and Power BI dashboard included in this repository.

---

## 📁 Project Structure

```text
Superstore-Sales-Analysis/
│
├── README.md
│
├── SQL/
│   └── superstore_analysis.sql
│
├── Dataset/
│   └── superstore.csv
│
├── PowerBI/
│   └── Superstore_Sales_Analysis.pbix
│
└── Dashboard/
    └── dashboard_screenshot.png
```

---

## 🚀 Project Workflow

```text
Raw Dataset
     ↓
Data Preparation
     ↓
Import Data into MySQL
     ↓
SQL Analysis
     ↓
Business Queries
     ↓
Connect Data to Power BI
     ↓
Create KPIs & Visualizations
     ↓
Add Slicers & Filters
     ↓
Interactive Dashboard
     ↓
Business Insights
```

---

## 🧠 Skills Demonstrated

### SQL

* Database Creation
* Table Creation
* Data Import
* SELECT statements
* WHERE conditions
* GROUP BY
* ORDER BY
* Aggregate Functions
* SUM()
* COUNT()
* AVG()
* Filtering
* Business Data Analysis

### Power BI

* Data Import
* Data Modeling
* KPI Cards
* Charts and Graphs
* Slicers
* Filters
* Dashboard Design
* Interactive Visualizations
* Business Intelligence

### Analytical Skills

* Exploratory Data Analysis
* KPI Analysis
* Sales Analysis
* Profitability Analysis
* Customer Segment Analysis
* Regional Analysis
* Product Performance Analysis
* Business Insight Generation

---

## 📌 Business Problem

A retail company wants to understand its sales and profitability performance across different products, customers, regions, and shipping methods.

The objective is to use historical sales data to answer questions such as:

* What are the major sources of revenue?
* Which products and categories perform best?
* Which regions generate the most sales?
* Which customer segments are most valuable?
* How does profitability vary across products and regions?
* How can management use the data to make better business decisions?

This project addresses these questions using **SQL analysis and an interactive Power BI dashboard**.

---

## 📷 Dashboard Preview

Add your Power BI dashboard screenshot here.

Example:

![Superstore Power BI Dashboard](Dashboard/dashboard_screenshot.png)

---

## ▶️ How to Use This Project

### Step 1 — Download the Repository

Clone or download this repository.

### Step 2 — Open the SQL File

Open:

```text
SQL/superstore_analysis.sql
```

Run the SQL queries in **MySQL Workbench** or another MySQL environment.

### Step 3 — Explore the Dataset

The original dataset is available in:

```text
Dataset/superstore.csv
```

### Step 4 — Open the Power BI Dashboard

Open:

```text
PowerBI/Superstore_Sales_Analysis.pbix
```

in Microsoft Power BI Desktop.

### Step 5 — Interact With the Dashboard

Use the available slicers and filters to explore sales, profit, categories, regions, segments, and other business metrics.

---

## 🔗 Project Files

* **SQL Analysis:** `SQL/superstore_analysis.sql`
* **Dataset:** `Dataset/superstore.csv`
* **Power BI Dashboard:** `PowerBI/Superstore_Sales_Analysis.pbix`
* **Dashboard Screenshot:** `Dashboard/dashboard_screenshot.png`

---

## 👩‍💻 Author

**Sonah**

Data Analytics Project
Skills: **SQL | Power BI | Excel | Python | Data Analysis**

---

## ⭐ Conclusion

This project demonstrates how SQL and Power BI can be used together to convert raw retail sales data into actionable business insights.

SQL was used for **data analysis and business queries**, while Power BI was used to create an **interactive and user-friendly dashboard** for decision-making.
