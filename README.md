Banking Transactions Data Warehouse & BI Dashboard
Project Overview : 

This project iimplements a Data Warehouse for Banking Transaction Analysis and a Business Intelligence (BI) dashboard for decision-making.

The system is designed to help bank managers, branch managers, and finance officers analyze transactional data to answer key questions such as:

Which branches generate the most revenue?

What types of transactions are most frequent?

How does transaction volume evolve over time?

What is the fraud rate?

How do customers behave based on income, age, or spending categories?

The project demonstrates the full ETL process, dimension/fact modeling, and data visualization using Matplotlib and Pandas.

Technologies Used

Database: PostgreSQL (pgAdmin)

ETL: Python + pygrametl

Data Cleaning & Transformation: Python + Pandas

Visualization / BI Dashboard: Python + Matplotlib

Version Control: Git / GitHub

Project Structure
Banking_DW_Project/
│
├── README.md
├── create_tables.sql       # SQL script to create dimension and fact tables
├── Banking_Transactions_USA_2023_2024.csv      # Original dataset
├── Banking_Transactions_USA_2023_2024_cleaned.csv  # Cleaned dataset (duplicates/missing removed)
├── etl_load.py             # Python script: ETL process using pygrametl
├── dashboard.py            # Python script: calculates KPIs and generates charts
└── requirements.txt        # Python dependencies (psycopg2, pandas, pygrametl, matplotlib)

Data Source

Dataset: Simulated banking transactions for USA (2023–2024)

Columns include: Transaction_ID, Transaction_Date, Transaction_Amount, Transaction_Type, Category, Merchant_Name, City, Country, Payment_Method, Customer_Age, Customer_Gender, Customer_Occupation, Customer_Income, Account_Balance, Transaction_Status, Fraud_Flag, Discount_Applied, Loyalty_Points_Earned

Data cleaning steps:

Removed duplicates

Handled missing values

Converted appropriate columns to correct types (numeric, boolean, date)

Data Warehouse Design

Schema Type: Star Schema

Fact Table: fact_transactions

Measures: transaction_amount, account_balance, loyalty_points_earned

Foreign keys to all dimensions

Dimension Tables:

dim_time – day, month, year, weekday

dim_customer – age, gender, occupation, income

dim_merchant – merchant_name, category

dim_location – city, country

dim_payment_method – payment_method

dim_transaction_type – transaction_type

dim_transaction_status – transaction_status, fraud_flag, discount_applied

ETL Process

Extract: Load CSV dataset using pygrametl.CSVSource

Transform:

Clean missing values and duplicates

Convert data types: numeric, boolean, date

Create derived columns (e.g., income brackets, year-month)

Load:

Populate dimension tables using CachedDimension

Populate fact table using FactTable

Key Performance Indicators (KPIs)

Total transaction amount over time

Number of transactions per city

Transaction types (Debit/Credit)

Transactions by payment method

Fraud rate

Transaction amount distribution

Monthly trends

Spending by category

Customer segmentation by income

BI Dashboard / Visualizations

All KPIs are visualized using Matplotlib:

Line charts: Total transactions over time, monthly trends

Bar charts: Transactions per city, spending by category, transactions by payment method

Pie charts: Transaction types, fraud rate

Histogram: Transaction amount distribution, customer income distribution

Box plot: Transaction amount by income bracket

Project Highlights

Fully implemented star schema with multiple dimensions

ETL process automated in Python using pygrametl

Cleaned and transformed real-world style banking dataset

Created interactive BI dashboard for decision-making

Demonstrated fraud detection insights and customer segmentation

school project 

Program: Business Intelligence / Data Warehouse Project

Date: January 2026
