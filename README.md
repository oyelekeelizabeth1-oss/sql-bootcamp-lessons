## SQL Data Cleaning and Exploratory Data Analysis

## Project Overview

This project focuses on exploring a layoffs dataset using SQL. I worked on two main stages: Data Cleaning and Exploratory Data Analysis (EDA).

The first stage involved preparing the dataset by checking for duplicates, handling missing values, standardising data and removing incomplete records.

After cleaning the data, I carried out exploratory analysis to understand the layoffs recorded across different companies, industries, countries and years.

## Tools Used

- MySQL
- MySQL Workbench

## Project Files

- [Data Cleaning](Data_cleaning_layoffs.sql) – Contains the SQL queries used to clean and prepare the dataset.

- [Exploratory data analysis](Exploratory_data_analysis.sql) – Contains the queries used to explore the cleaned dataset and identify patterns in the layoffs data.


## Dataset

The dataset used in this project contains information about company layoffs across different industries, countries and locations.

It includes details such as:
- Company name
- Location
- Industry
- Total number of employees laid off
- Percentage of employees laid off
- Date of layoffs
- Company stage
- Country
- Funds raised (in millions)

The dataset was used for both the data cleaning and exploratory data analysis stages of this project.

**Source:** https://www.kaggle.com/datasets/swaptr/layoffs-2022


## 1. Data Cleaning

The data cleaning stage involved preparing the dataset for analysis.

Some of the steps carried out include:

- Creating staging tables to preserve the original dataset.
- Identifying and removing duplicate records using `ROW_NUMBER()`.
- Standardising company names and industry entries.
- Using `TRIM()` to remove unwanted spaces.
- Converting blank values to `NULL`.
- Populating missing industry values where possible using a self-join.
- Converting the date column to the appropriate date format.
- Removing records where both total layoffs and percentage laid off were missing.

## 2. Exploratory Data Analysis (EDA)

After cleaning the dataset, I explored it to understand the layoffs data and identify different patterns.

Some of the areas explored include:

- Identifying the highest number and percentage of layoffs.
- Finding companies that laid off 100% of their workforce.
- Analysing total layoffs by company, industry and country.
- Examining layoffs across different years and company stages.
- Analysing monthly layoffs and calculating rolling totals.
- Identifying the top five companies with the highest layoffs for each year using `DENSE_RANK()`.

## SQL Skills Demonstrated

Through this project, I practised and applied several SQL concepts, including:

- Aggregate functions
- GROUP BY and ORDER BY
- Joins and self-joins
- Common Table Expressions (CTEs)
- Window functions
- ROW_NUMBER() and DENSE_RANK()
- CASE statements
- String functions
- Date functions
- Data standardisation and handling missing values

## What I Learned

Working on this project helped me understand how SQL can be used to clean, organise and analyse real-world datasets.

I also gained more practical experience working with CTEs, joins and window functions, particularly when identifying duplicates, calculating rolling totals and ranking companies.

This project was an opportunity to practise what I had learned and become more comfortable working with SQL beyond individual lessons.


## Credits

This project was completed as part of my SQL learning journey, using the SQL tutorials by Alex The Analyst as a learning resource.

The project helped me practise data cleaning and exploratory data analysis using MySQL.
