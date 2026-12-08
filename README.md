# 🏎️ F1 Racing Analytics – SQL Project

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Domain](https://img.shields.io/badge/Domain-Formula%201-E10600)
![Level](https://img.shields.io/badge/Level-Basic%20to%20Advanced-success)

A structured SQL project that explores historical Formula 1 data using **MySQL**, covering database design, data loading, data-quality validation, exploratory analysis, and analytical queries ranging from basic to advanced.

---

## 📑 Table of Contents

- [🔍 Project Overview](#-project-overview)
- [🗄️ Database Schema](#️-database-schema)
- [📂 SQL Files](#-sql-files)
- [🧹 Data Cleaning](#-data-cleaning)
- [🛠️ Tools & SQL Concepts](#️-tools--sql-concepts)
- [🚀 How to Run](#-how-to-run)
- [🎯 Project Goal](#-project-goal)
- [👤 Author](#-author)

---

## 🔍 Project Overview

This project analyses Formula 1 racing data in **MySQL**. It covers:

- 🏗️ Database creation and table design
- 📥 Data insertion and validation
- ✅ Data-quality checks
- 📊 Exploratory data analysis
- 📈 SQL analysis at basic, intermediate, and advanced levels

---

## 🗄️ Database Schema

The database is named **`F1_RACING_ANALYTICS`** and contains the following tables:

| # | Table | # | Table |
|---|---|---|---|
| 1 | 🏁 `circuits` | 6 | 🚦 `races` |
| 2 | 🏭 `constructors` | 7 | 🏆 `results` |
| 3 | 🧑‍✈️ `drivers` | 8 | ⏱️ `qualifying` |
| 4 | 📋 `status` | 9 | 🔧 `pit_stops` |
| 5 | 🔁 `lap_times` | 10 | 📊 `driver_standings` |

---

## 📂 SQL Files

| File | Description |
|---|---|
| 🧱 `01_database_setup_and_insertion.sql` | Creates the database and tables, defines primary and foreign keys, and documents data insertion and validation. |
| 🧹 `02_data_cleaning.sql` | Checks record counts, missing values, duplicate IDs, and potentially invalid values. |
| 🔎 `03_exploratory_analysis.sql` | Explores dataset size, race history, drivers, constructors, and circuits. |
| 🟢 `04_basic_sql_analysis.sql` | Uses joins, filtering, grouping, `HAVING`, sorting, and limits to answer basic racing questions. |
| 🟡 `05_intermediate_sql_analysis.sql` | Uses aggregate functions, joins, and subqueries for podium, constructor, circuit, and qualifying analysis. |
| 🔴 `06_advanced_sql_analysis.sql` | Uses nested queries and window functions such as `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, and `LAG()`. |

---

## 🧹 Data Cleaning

The data-cleaning script focuses on **data-quality checks**. It identifies:

- ❓ Missing driver names, race dates, and constructor names
- 🔁 Duplicate driver and race IDs
- 📅 Future driver birth dates
- ➖ Negative points
- ➖ Negative lap counts

> ℹ️ **Note:** These queries only **flag** records that may need attention. They do not automatically modify or delete any data.

---

## 🛠️ Tools & SQL Concepts

**Tools**
- 🐬 MySQL
- 🖥️ MySQL Workbench

**Concepts**
- 🏗️ Database and table creation
- 🔑 Primary and foreign keys
- ✅ Data validation and quality checks
- 🔗 Joins and aggregate functions
- 🧮 `GROUP BY`, `HAVING`, `WHERE`, `ORDER BY`, `LIMIT`
- 🧩 Subqueries and nested queries
- 🪟 Window functions and ranking

---

## 🚀 How to Run

1. 🔌 Open **MySQL Workbench** and connect to your MySQL server.
2. 🧱 Run `01_database_setup_and_insertion.sql` first.
3. 📥 Import the required CSV data into the tables using the **MySQL Workbench Table Data Import Wizard** (the insertion file describes this workflow).
4. 🧹 Run `02_data_cleaning.sql` to review data quality.
5. 📊 Run files `03` through `06` in order to explore and analyse the data.

### ⚠️ Requirements & Notes

- 📦 The SQL scripts **do not include** the source CSV datasets. You will need the corresponding data files to populate the tables before running the analysis queries.
- 🪟 The advanced script uses window functions, so **MySQL 8.0 or later** is required.

---

## 🎯 Project Goal

To practise SQL and derive insights from historical Formula 1 data, including:

- 🧑‍✈️ Driver performance
- 🏭 Constructor points
- 🚦 Race participation
- 🏁 Circuits
- ⏱️ Qualifying results
- 📊 Season-wise rankings

---

## 👤 Author

**Rushikesh Kardile**

This project was created as part of my learning and practical work in **SQL Data Analytics using MySQL**.

---

⭐ If you find this project useful, feel free to star the repository!
