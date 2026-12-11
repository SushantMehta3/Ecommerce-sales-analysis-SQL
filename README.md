# Ecommerce-sales-analysis-SQL
An end-to-end SQL Ecommerce Sales Analysis project focused on uncovering business insights through sales performance, customer behavior, product trends, regional analysis, and return rate analysis using SQL queries.


# 🛒 Ecommerce Sales Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing an Ecommerce business using SQL to uncover meaningful insights into sales performance, customer behavior, product performance, regional trends, and product returns.

The objective is to transform raw transactional data into actionable business insights that can help stakeholders understand revenue patterns, identify top-performing products and customers, evaluate regional performance, and improve business strategies.

## 🎯 Project Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing products and product categories.
- Understand customer purchasing behavior and segmentation.
- Evaluate customer lifetime value (CLV) and repeat purchase rates.
- Analyze monthly, yearly, and weekly sales trends.
- Compare sales and order performance across different regions.
- Identify product return patterns and frequent return customers.

## 🗄️ Database Schema

The project consists of five tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer information and details. |
| Products | Contains product details, prices, and categories. |
| Orders | Stores order transactions and order dates. |
| OrderDetails | Contains individual products, quantities, and order-level details. |
| Regions | Contains geographical and regional information. |

## 📊 Business Questions & SQL Analysis

### 1. General Sales Insights

1.1. Calculate the total revenue generated over the entire period.

1.2. Calculate revenue excluding returned orders.

1.3. Analyze total revenue by year and month.

1.4. Calculate revenue by product and product category.

1.5. Calculate the Average Order Value (AOV) across all orders.

1.6. Analyze Average Order Value (AOV) by year and month.

1.7. Calculate the average order size by region.

### 2. Customer Insights

2.1. Identify the top 10 customers based on total revenue spent.

2.2. Calculate the repeat customer rate.

2.3. Calculate the average time between two consecutive orders for the same customer, region-wise.

2.4. Segment customers based on their total spending:

| Customer Segment | Total Spend |
|---|---|
| Platinum | Greater than 1500 |
| Gold | 1000–1500 |
| Silver | 500–999 |
| Bronze | Less than 500 |

2.5. Calculate Customer Lifetime Value (CLV).

### 3. Product & Order Insights

3.1. Identify the top 10 most sold products based on quantity.

3.2. Identify the top 10 most sold products based on revenue.

3.3. Identify products with the highest return rates.

3.4. Calculate return rates by product category.

3.5. Calculate the average product price by region.

3.6. Analyze sales trends for each product category.

### 4. Temporal Trends

4.1. Analyze monthly sales trends over the past year.

4.2. Analyze changes in Average Order Value (AOV) by month and week.

### 5. Regional Insights

5.1. Identify regions with the highest and lowest order volumes.

5.2. Calculate revenue by region and compare regional sales performance.

### 6. Return & Refund Insights

6.1. Calculate the overall return rate by product category.

6.2. Calculate the overall return rate by region.

6.3. Identify customers who make frequent returns.

## 🛠️ Tools & Technologies

- **SQL:** Data querying, transformation, aggregation, and analysis.
- **Relational Database:** Database management and querying.
- **GitHub:** Project documentation and version control.

## 📈 Key SQL Concepts Used

This project demonstrates practical applications of:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- INNER JOIN, LEFT JOIN
- Subqueries and Common Table Expressions (CTEs)
- CASE Statements
- Window Functions (RANK, DENSE_RANK, ROW_NUMBER, LAG)
- Date and Time Functions
- Conditional Aggregation
- Percentage and Ratio Calculations

## 📂 Project Structure

ecommerce-sales-analysis-sql/
│
├── README.md
│
├── dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_details.csv
│   └── regions.csv
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_general_sales_insights.sql
│   ├── 03_customer_insights.sql
│   ├── 04_product_order_insights.sql
│   ├── 05_temporal_trends.sql
│   ├── 06_regional_insights.sql
│   └── 07_return_refund_insights.sql
│

## 💡 Business Value

The analysis aims to provide insights that can help an Ecommerce business:

- Increase revenue by identifying high-performing products and categories.
- Improve customer retention through customer segmentation and repeat purchase analysis.
- Identify valuable customers using Customer Lifetime Value (CLV).
- Optimize regional sales strategies based on geographical performance.
- Understand seasonal demand and monthly sales patterns.
- Reduce product returns by identifying products and categories with high return rates.

## 🚀 Project Outcomes

By completing this project, I aim to demonstrate my ability to:

- Work with relational databases and multiple-table datasets.
- Write efficient and structured SQL queries.
- Apply advanced SQL concepts to real-world business problems.
- Perform exploratory data analysis using SQL.
- Translate business requirements into analytical queries.
- Generate actionable insights to support data-driven decision-making.

## 👨‍💻 Author

SUSHANT MEHTA

Aspiring Analyst | SQL | Data Analytics | Business Intelligence | Product Analytics

Passionate about leveraging data to uncover insights, solve business problems, understand customer behavior, and support data-driven decision-making.

---

⭐ If you find this project useful, feel free to explore the SQL queries and share your feedback!
