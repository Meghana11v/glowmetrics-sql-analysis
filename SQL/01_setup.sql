-- GlowMetrics: Database setup (MySQL 8.0+)
-- In MySQL Workbench: open this file and click the lightning icon to run all of it.

CREATE DATABASE IF NOT EXISTS glowmetrics;
USE glowmetrics;

-- Removes any old "products" table in this database, so you can re-run the script
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id       INT PRIMARY KEY,
    product_name     VARCHAR(100) NOT NULL,
    brand            VARCHAR(50),             -- NULL = brand not recorded
    category         VARCHAR(50) NOT NULL,    -- Skincare, Makeup, Haircare, Fragrance
    price            DECIMAL(8,2) NOT NULL,
    discount_percent INT,                     -- 0 = no discount, NULL = not recorded
    stock_quantity   INT,                     -- 0 = out of stock, NULL = not counted yet
    units_sold       INT NOT NULL,
    rating           DECIMAL(2,1)             -- NULL = no rating yet
);

INSERT INTO products
    (product_id, product_name, brand, category, price,
     discount_percent, stock_quantity, units_sold, rating)
VALUES
    (1,  'Vitamin C Serum',        'DewLab',      'Skincare',  699.00, 10,   45,   320, 4.5),
    (2,  'Hydrating Face Wash',    'DewLab',      'Skincare',  299.00, 0,    0,    510, 4.2),
    (3,  'SPF 50 Sunscreen',       'SunVeda',     'Skincare',  499.00, 15,   120,  640, 4.6),
    (4,  'Night Repair Cream',     'Lumora',      'Skincare',  899.00, NULL, 8,    95,  4.1),
    (5,  'Aloe Gel',               NULL,          'Skincare',  199.00, 0,    NULL, 210, 3.9),
    (6,  'Matte Lipstick',         'Velvet Muse', 'Makeup',    449.00, 0,    60,   430, 4.4),
    (7,  'Liquid Foundation',      'Velvet Muse', 'Makeup',    799.00, 20,   0,    275, 4.0),
    (8,  'Volumizing Mascara',     'Lumora',      'Makeup',    549.00, 0,    3,    180, 3.7),
    (9,  'Glow Highlighter',       'Velvet Muse', 'Makeup',    599.00, NULL, 25,   0,   NULL),
    (10, 'Argan Oil Shampoo',      'RootRitual',  'Haircare',  399.00, 0,    75,   360, 4.3),
    (11, 'Keratin Hair Mask',      'RootRitual',  'Haircare',  649.00, 25,   NULL, 140, 4.2),
    (12, 'Anti-Frizz Serum',       'RootRitual',  'Haircare',  349.00, 10,   0,    220, 3.8),
    (13, 'Scalp Scrub',            NULL,          'Haircare',  425.00, 0,    30,   0,   NULL),
    (14, 'Rose Body Mist',         'Petal & Co',  'Fragrance', 349.00, 0,    90,   300, 4.0),
    (15, 'Oud Eau de Parfum',      'Petal & Co',  'Fragrance', 1499.00, 5,   12,   55,  NULL);
