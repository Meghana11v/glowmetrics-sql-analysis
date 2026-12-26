# GlowMetrics: Beauty Retail Analysis using SQL

A learning project in MySQL 8.0+ that answers beauty retail business questions. I am building it step by step as I learn SQL.

**Data:** made-up sample data for practice (one `products` table, 15 rows).

## Structure

- `sql/01_setup.sql`: creates the database and table, and loads the data
- `sql/02_basic_filtering.sql`: business questions answered with filtering

## How to run

Open the files in MySQL Workbench and run them in number order.
Note: `01_setup.sql` drops and recreates the `products` table.

## Progress

- [x] Filtering rows with `SELECT`, `FROM`, `WHERE`, `AND`, `OR` and parentheses
- [x] Handling missing values with `IS NULL`, and telling `0` apart from `NULL`
- [x] Solved 5 business questions on stock, ratings, price and discounts
- [x] Filtering with lists and ranges using IN and BETWEEN
- [x] Solved 10 business questions using basic filtering
