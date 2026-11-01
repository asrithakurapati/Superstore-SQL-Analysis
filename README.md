# Superstore SQL Analysis

## 1. Project Overview

This project analyses the Sample Superstore retail dataset using MySQL to explore sales, profit, customer behaviour, product performance, and regional trends.

## 2. Business Objectives

- Analyse overall sales and profit.
- Identify top-performing regions and product categories.
- Identify high-value customers.
- Examine sales and profitability trends.
- Answer business questions using SQL.

## 3. Database Description

**Database:** `superstore_db`

The database contains three main tables:

- `customers` – Customer information.
- `products` – Product details.
- `orders` – Order and sales transactions.

**Dataset size:** 9,994 order records, 793 customers, and 1,862 products.

## 4. Tools and Technologies

- MySQL
- MySQL Workbench 8.0
- SQL
- GitHub

## 5. Database Schema

The database consists of three related tables connected through primary and foreign keys.

![Database ERD](images/erd.png)

## 6. SQL Analysis and Concepts

A total of 32 SQL questions were analysed using:

- Filtering, sorting, and aggregate functions
- GROUP BY and HAVING
- Joins and subqueries
- Common Table Expressions (CTEs)
- Window functions
- Ranking and running totals
- Date functions

## 7. Key Business Findings

- Total sales: **$2,297,200.86**
- Highest-selling region: **West – $725,457.82**
- Highest-selling category: **Technology – $836,154.03**
- Highest average profit: **Technology – $51.22**
- Top customer: **Sean Miller – $25,043.05**
- West contributed **31.58%** of total sales.

## 8. Project Structure

```text
Superstore-SQL-Analysis/
│
├── README.md
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_data_validation.sql
│   └── 03_business_analysis.sql
│
└── images/
    └── erd.png
```

## 9. Author

**Asritha Kurapati**

B.Tech – Computer Science and Engineering  
Sree Venkateswara College of Engineering | 2027

GitHub: https://github.com/asrithakurapati
LinkedIn : https://www.linkedin.com/in/asritha-kurapati/