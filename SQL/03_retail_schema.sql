USE sephora_retail;

-- Drop child tables first to respect Foreign Keys
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS brands;

-- 1. Brands Table
CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL,
    is_private_label TINYINT(1) NOT NULL DEFAULT 0
);

-- 2. Products Table
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category VARCHAR(100),
    price_usd DECIMAL(10, 2) NOT NULL,
    sale_price_usd DECIMAL(10, 2) NULL,
    rating DECIMAL(3, 2) NULL,
    loves_count INT DEFAULT 0,
    out_of_stock TINYINT(1) DEFAULT 0,
    is_exclusive TINYINT(1) DEFAULT 0,
    FOREIGN KEY (brand_id) REFERENCES brands(brand_id)
);

-- 3. Customers Table (with Beauty Insider Loyalty Tiers)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    loyalty_tier ENUM('Insider', 'VIB', 'Rouge') NOT NULL DEFAULT 'Insider',
    signup_date DATE NOT NULL
);

-- 4. Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('Completed', 'Cancelled', 'Returned') NOT NULL DEFAULT 'Completed',
    promo_code VARCHAR(30) NULL,
    discount_pct DECIMAL(5, 2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 5. Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 6. Reviews Table
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    rating TINYINT NULL CHECK (rating BETWEEN 1 AND 5),
    is_recommended TINYINT(1) NULL,
    review_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Populate Brands from Kaggle Staging Table (Top Sephora Brands + Private Label)
INSERT INTO brands (brand_id, brand_name, is_private_label)
SELECT DISTINCT
    brand_id,
    brand_name,
    CASE WHEN brand_name = 'SEPHORA COLLECTION' THEN 1 ELSE 0 END
FROM raw_sephora_products
WHERE brand_name IN (
    'SEPHORA COLLECTION', 'Rare Beauty by Selena Gomez', 'The Ordinary',
    'LANEIGE', 'Fenty Beauty by Rihanna', 'Sol de Janeiro', 'Drunk Elephant',
    'Charlotte Tilbury', 'Tatcha', 'Glow Recipe', 'NARS', 'Paula\'s Choice'
);

-- Populate Products from Kaggle Staging Table
INSERT INTO products(
    product_id, product_name, brand_id, category, price_usd, 
    sale_price_usd, rating, loves_count, out_of_stock, is_exclusive
)
SELECT 
    product_id,
    LEFT(product_name, 255),
    brand_id,
    NULLIF(primary_category, ''),
    price_usd,
    NULLIF(sale_price_usd, ''),
    NULLIF(rating, ''),
    loves_count,
    out_of_stock,
    sephora_exclusive
FROM raw_sephora_products
WHERE brand_id IN (SELECT brand_id FROM brands);

-- Clean up any hidden whitespace or carriage returns on product_id
SET SQL_SAFE_UPDATES = 0;
UPDATE products SET product_id = TRIM(BOTH '"' FROM TRIM(REPLACE(product_id, '\r', '')));
SET SQL_SAFE_UPDATES = 1;

-- Seed Customers (Includes Beauty Insider tiers + customer with 0 orders)
INSERT INTO customers (customer_id, full_name, email, loyalty_tier, signup_date) VALUES
(1, 'Aarav Sharma', 'aarav.s@example.com', 'Rouge', '2025-01-10'),
(2, 'Diya Nair', 'diya.n@example.com', 'VIB', '2025-02-14'),
(3, 'Rohan Verma', 'rohan.v@example.com', 'Insider', '2025-03-05'),
(4, 'Ananya Iyer', 'ananya.i@example.com', 'Rouge', '2025-03-22'),
(5, 'Kavya Menon', 'kavya.m@example.com', 'VIB', '2025-04-18'),
(6, 'Siddharth Rao', 'sid.r@example.com', 'Insider', '2025-05-02'),
(7, 'Meera Patel', 'meera.p@example.com', 'Insider', '2025-06-11'); -- Edge case: 0 orders

-- Seed Orders (Includes repeat buyers, promo codes, same-day orders, cancelled/returned)
INSERT INTO orders (order_id, customer_id, order_date, status, promo_code, discount_pct) VALUES
(101, 1, '2025-04-12', 'Completed', 'ROUGE20', 20.00),
(102, 1, '2025-05-28', 'Completed', NULL, 0.00),
(103, 1, '2025-07-15', 'Completed', 'ROUGE20', 20.00),
(104, 2, '2025-04-14', 'Completed', 'VIB15', 15.00),
(105, 2, '2025-06-20', 'Returned', NULL, 0.00),
(106, 3, '2025-04-16', 'Completed', 'INSIDER10', 10.00),
(107, 4, '2025-05-01', 'Completed', NULL, 0.00),
(108, 4, '2025-05-01', 'Completed', 'ROUGE20', 20.00), -- Edge case: same-day second order
(109, 5, '2025-05-19', 'Cancelled', 'VIB15', 15.00),
(110, 6, '2025-06-25', 'Completed', NULL, 0.00);

-- Grab 8 exact product_ids directly from the loaded products table
SET @p1 = (SELECT product_id FROM products LIMIT 1 OFFSET 0);
SET @p2 = (SELECT product_id FROM products LIMIT 1 OFFSET 1);
SET @p3 = (SELECT product_id FROM products LIMIT 1 OFFSET 2);
SET @p4 = (SELECT product_id FROM products LIMIT 1 OFFSET 3);
SET @p5 = (SELECT product_id FROM products LIMIT 1 OFFSET 4);
SET @p6 = (SELECT product_id FROM products LIMIT 1 OFFSET 5);
SET @p7 = (SELECT product_id FROM products LIMIT 1 OFFSET 6);
SET @p8 = (SELECT product_id FROM products LIMIT 1 OFFSET 7);

-- Seed Order Items (Guaranteed foreign-key match)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(101, @p1, 1, 59.00),
(101, @p2, 2, 16.00),
(102, @p2, 1, 16.00), -- Repeat purchase of same item by customer 1
(103, @p3, 1, 34.00), -- Historical price edge case
(104, @p4, 1, 42.00),
(105, @p5, 1, 38.00), -- Returned order item
(106, @p6, 2, 22.00),
(107, @p7, 1, 28.00),
(108, @p8, 1, 24.00), -- Same-day second order item
(109, @p1, 1, 59.00), -- Cancelled order item
(110, @p3, 1, 36.00);

-- Seed Reviews (Includes NULL rating edge case)
INSERT INTO reviews (customer_id, product_id, rating, is_recommended, review_date) VALUES
(1, @p1, 5, 1, '2025-04-20'),
(1, @p2, 4, 1, '2025-06-05'),
(2, @p4, 5, 1, '2025-04-25'),
(2, @p5, 2, 0, '2025-06-22'),
(3, @p6, 4, 1, '2025-04-28'),
(4, @p7, NULL, 1, '2025-05-10'), -- Edge case: rating left NULL
(6, @p3, 5, 1, '2025-07-02');
