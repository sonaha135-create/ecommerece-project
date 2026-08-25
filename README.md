# 🛒 Superstore E-Commerce Sales Analysis

## 📌 Project Overview

This project analyzes Superstore e-commerce sales data to understand sales performance, profitability, product category performance, regional trends, and the impact of discounts.

The project uses **SQL/MySQL** for data cleaning and analysis and **Power BI** for creating an interactive business dashboard.

---

## 🎯 Objectives

- Analyze overall sales and profit performance
- Identify the most profitable product categories
- Compare sales and profitability across regions
- Analyze product and customer performance
- Examine the impact of discounts on profitability
- Create an interactive Power BI dashboard
- Generate meaningful business insights from the data

---

## 🗂️ Dataset

The cleaned dataset contains **9,977 records** and includes information related to:

- Orders
- Customers
- Products
- Categories and Sub-Categories
- Sales
- Quantity
- Discount
- Profit
- Regions

---

## 🧹 Data Cleaning

The data was prepared and cleaned using SQL/MySQL before performing the analysis.

The cleaning process included:

- Checking for duplicate records
- Handling missing values
- Checking and correcting data types
- Standardizing data where required
- Validating numerical fields
- Preparing the cleaned dataset for analysis and visualization

---

## 🛠️ Tools & Technologies

- **MySQL** – Data cleaning and SQL analysis
- **SQL** – Data querying and aggregation
- **Power BI** – Interactive dashboard and data visualization
- **DAX** – KPI and calculated measures

---

## 🔍 SQL Analysis

SQL was used to perform different business analyses, including:

- Total Sales
- Total Profit
- Total Quantity Sold
- Total Discount
- Profit Margin
- Category-wise Sales and Profit
- Region-wise performance
- Product performance
- Customer analysis
- Discount and profitability analysis

### Key SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- Aggregate Functions
- CASE Statements
- JOINs
- Calculated Metrics

---

## 📊 Power BI Dashboard

An interactive Power BI dashboard was created to provide a visual overview of the business performance.

### Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Sales | ₹2.30M |
| Total Profit | ₹286.24K |
| Units Sold | 37.82K |
| Profit Margin | 12.47% |
| Total Discount | ~1.56K |

### Category Profit Margin

| Category | Profit Margin |
|---|---:|
| Technology | 17.40% |
| Office Supplies | 17.03% |
| Furniture | 2.49% |

---

## 💡 Key Insights

- The business generated approximately **₹2.30M in total sales** and **₹286.24K in total profit**.
- The overall profit margin was approximately **12.47%**.
- **Technology** had the highest profit margin at **17.40%**.
- **Office Supplies** had a profit margin of **17.03%**.
- **Furniture** had a significantly lower profit margin of **2.49%**, indicating weaker profitability compared with the other categories.
- The dashboard provides interactive analysis using filters for different business dimensions.

---

## 📈 Dashboard Features

The Power BI dashboard includes:

- Total Sales KPI
- Total Profit KPI
- Units Sold KPI
- Total Discount KPI
- Profit Margin KPI
- Sales Trend Analysis
- Category-wise Sales Analysis
- Category-wise Profit Analysis
- Regional Analysis
- Top Product Analysis
- Discount vs Profit Analysis
- Interactive Filters/Slicers

---

## 📁 Project Structure

```text
Superstore-Ecommerce-Analysis/
│
├── README.md
├── superstore_analysis.sql
├── cleaned_superstore.csv
└── dashboard.png
