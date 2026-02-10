# 💰 Personal Finance Tracker

A SQL-based project to track and analyze personal income and expenses using MySQL.

## 📋 Project Overview

This project demonstrates fundamental SQL skills including:
- Database design and table creation
- Primary and foreign key relationships
- INSERT, SELECT, UPDATE operations
- JOIN operations to combine tables
- Aggregate functions (SUM, COUNT, AVG)
- Data filtering and grouping
- Window functions for running totals

## 🗄️ Database Structure

### Tables

#### `categories`
Stores income and expense categories
- `category_id` - INT, Primary Key, Auto Increment
- `category_name` - TEXT
- `category_type` - TEXT

#### `transactions`
Records all financial transactions
- `transaction_id` - INT, Primary Key, Auto Increment
- `transaction_date` - DATE, Transaction date
- `amount` - DECIMAL(10,2), Amount (positive = income, negative = expense)
- `category_id` - INT, Foreign Key → categories
- `description` - VARCHAR(200), Transaction description

## 🚀 How to Run

### Step 1: Create Database
```sql
CREATE DATABASE finance_tracker;
USE finance_tracker;
```

### Step 2: Run Setup Script
Execute `setup.sql` to create tables and insert sample data

### Step 3: Try Analysis Queries
Run queries from `queries.sql` to analyze the financial data

## 📊 Sample Analysis

### Key Insights from Sample Data:
- **Total Balance**: Calculate net worth across all transactions
- **Income vs Expenses**: Compare total earnings vs spending
- **Category Breakdown**: Identify spending patterns by category
- **Top Expenses**: Find the biggest expense items
- **Running Balance**: Track balance changes over time

## 💡 Skills Demonstrated

- ✅ Database design and normalization
- ✅ DDL (CREATE TABLE, constraints)
- ✅ DML (INSERT, SELECT)
- ✅ INNER JOIN operations
- ✅ Aggregate functions (SUM, COUNT, AVG)
- ✅ GROUP BY and HAVING clauses
- ✅ Date functions and formatting
- ✅ Conditional aggregation (CASE WHEN)
- ✅ Window functions (running totals)
- ✅ Subqueries and filtering

## 🛠️ Technologies Used

- **Database**: MySQL
- **Language**: SQL

## 📈 Future Enhancements

- Add budget tracking functionality
- Create views for common queries
- Implement stored procedures for data entry
- Add date range analysis queries
- Build monthly/yearly comparison reports

## 👤 Author

**Suhitha Somu**  
Data Analyst | Dallas, Texas

## 📝 Project Purpose

Created as a portfolio project to demonstrate SQL proficiency for data analyst positions. This project showcases practical database design and analytical querying skills applicable to real-world data analysis scenarios.

---

*Feel free to fork this project and customize it with your own financial data!*
```



