# F1 Racing Analytics – SQL Project

## Project Overview
This project explores Formula 1 racing data using **MySQL**. It covers database creation, data insertion, data-quality checks, exploratory analysis, and SQL analysis from basic to advanced levels.

## Database Schema
The database is named `F1_RACING_ANALYTICS` and includes these tables:

- `circuits`
- `constructors`
- `drivers`
- `status`
- `races`
- `results`
- `qualifying`
- `pit_stops`
- `lap_times`
- `driver_standings`

## SQL Files

| File | Description |
|---|---|
| `01_database_setup_and_insertion.sql` | Creates the database and tables, defines primary/foreign keys, and documents data insertion and validation. |
| `02_data_cleaning.sql` | Checks record counts, missing values, duplicate IDs, and potentially invalid values. |
| `03_exploratory_analysis.sql` | Explores dataset size, race history, drivers, constructors, and circuits. |
| `04_basic_sql_analysis.sql` | Uses joins, filtering, grouping, `HAVING`, sorting, and limits to answer basic racing questions. |
| `05_intermediate_sql_analysis.sql` | Uses aggregate functions, joins, and subqueries for podium, constructor, circuit, and qualifying analysis. |
| `06_advanced_sql_analysis.sql` | Uses nested queries and window functions such as `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, and `LAG()`. |

## Data Cleaning
The data-cleaning script focuses on **data-quality checks**. It checks for missing driver names, race dates and constructor names; duplicate driver/race IDs; future driver birth dates; negative points; and negative lap counts. These queries identify records that may need attention; they do not automatically modify or delete data.

## Tools & SQL Concepts
- MySQL / MySQL Workbench
- Database and table creation
- Primary and foreign keys
- Data validation and quality checks
- Joins and aggregate functions
- `GROUP BY`, `HAVING`, `WHERE`, `ORDER BY`, `LIMIT`
- Subqueries and nested queries
- Window functions and ranking

## How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Run `01_database_setup_and_insertion.sql` first.
3. Import the required CSV data into the tables using the MySQL Workbench Table Data Import Wizard (the insertion file notes this workflow).
4. Run `02_data_cleaning.sql` to review data quality.
5. Run files `03` through `06` in order to explore and analyse the data.

**Note:** The SQL scripts do not include the source CSV datasets. You will need the corresponding data files to populate the tables before running the analysis queries. The advanced script uses window functions, so use MySQL 8.0 or later.

## Project Goal
To practise SQL and derive insights from historical Formula 1 data, including driver performance, constructor points, race participation, circuits, qualifying results, and season-wise rankings.
