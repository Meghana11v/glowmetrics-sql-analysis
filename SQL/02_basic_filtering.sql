-- GlowMetrics: Basic filtering
-- Concepts: SELECT, FROM, WHERE, IS NULL, AND, OR, parentheses, IN, BETWEEN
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
  
-- Q6. Mid-range shelf: which products are priced from 300 to 600?
SELECT product_name, brand, price 
FROM products 
WHERE price BETWEEN 300 AND 600;

-- Q7. Brand review: which products are from DewLab, SunVeda or Lumora?
SELECT product_name, brand, units_sold
FROM products 
WHERE brand IN ('DewLab','SunVeda','Lumora');

-- Q8. Good but not top-rated: which Makeup and Haircare products
-- are rated from 4.0 to 4.4?
SELECT product_name, category, rating 
FROM products 
WHERE category IN ('Makeup','Haircare') 
   AND rating BETWEEN 4.0 AND 4.4;
   
-- Q9. Low-stock alert: which products still have stock,
-- but 10 units or fewer?
SELECT product_name, stock_quantity 
FROM products 
WHERE stock_quantity BETWEEN 1 AND 10;

-- Q10. Promo shortlist: which Skincare and Fragrance products priced
-- from 300 to 900 have a discount of 0, 5 or 10?
SELECT product_name, category, price, discount_percent FROM products WHERE category IN ('Skincare', 'Fragrance') AND price BETWEEN 300 AND 900 AND discount_percent IN (0,5,10);
