-- GlowMetrics: Basic filtering
-- Concepts: SELECT, FROM, WHERE, IS NULL, AND, OR, parentheses
-- Run 01_setup.sql first.

USE glowmetrics;

-- Q1. Which products are out of stock? Show name and brand.
SELECT product_name, brand
FROM products
WHERE stock_quantity = 0;

-- Q2. Which products don't have a rating yet?
SELECT product_name, units_sold, rating
FROM products
WHERE rating IS NULL;

-- Q3. Which Skincare products are priced under 600?
SELECT product_name, price
FROM products
WHERE price < 600
  AND category = 'skincare';

-- Q4. Which products are out of stock or not yet counted?
SELECT product_name, category, stock_quantity
FROM products
WHERE stock_quantity = 0
   OR stock_quantity IS NULL;

-- Q5. Which Makeup or Haircare products have no discount?
-- Products with a NULL (unrecorded) discount are not included.
SELECT product_name, category, price, discount_percent
FROM products
WHERE (discount_percent = 0)
  AND (category = 'Makeup' OR category = 'Haircare');
