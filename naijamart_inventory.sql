-- ==========================================================
-- 1. DATABASE CREATION
-- ==========================================================
CREATE DATABASE IF NOT EXISTS naijamart_db;
USE naijamart_db;


-- ==========================================================
-- 2. TABLE CREATION
-- ==========================================================
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Verify table structure (Useful for your submission screenshot)
DESCRIBE products;


-- ==========================================================
-- 3. INSERT RECORDS (10 Realistic Nigerian Market Products)
-- ==========================================================
INSERT INTO products (name, description, category, price, quantity) VALUES
('Mama Gold Rice (50kg)', 'Premium Nigerian parboiled long-grain rice, stone-free.', 'Grains & Staples', 78000.00, 15),
('Indomie Instant Noodles (Carton)', 'Super Pack chicken flavor instant noodles (40 packs per carton).', 'Groceries', 11500.00, 25),
('Devon Kings Cooking Oil (5L)', 'Cholesterol-free pure vegetable cooking oil in a 5-litre keg.', 'Cooking Oil', 14200.00, 18),
('Peak Full Cream Milk Powder (400g)', 'Rich and creamy instant full cream milk refill pack.', 'Beverages', 4800.00, 30),
('Milo Activ-Go Chocolate Drink (500g)', 'Nutritious chocolate malt beverage refill pouch.', 'Beverages', 4500.00, 22),
('Binatone 16-Inch Standing Fan', 'Durable 3-speed standing fan with quiet blades and timer.', 'Electronics', 42000.00, 6),
('Oraimo 20000mAh Power Bank', 'Fast-charging dual USB portable power bank with LED torch.', 'Electronics', 21500.00, 8),
('Hypo Bleach Super Pack (1L)', 'Multi-purpose stain remover and household disinfectant.', 'Household Items', 1800.00, 40),
('Golden Penny Semovita (5kg)', 'Smooth, easy-to-prepare Nigerian swallow flour.', 'Grains & Staples', 7500.00, 12),
('Minimie Chin Chin (Family Pack)', 'Crunchy, bite-sized Nigerian fried flour snack (450g).', 'Snacks', 1500.00, 5);


-- ==========================================================
-- 4. RETRIEVE RECORDS (SELECT)
-- ==========================================================

-- 4.1 Retrieve all products
SELECT * FROM products;

-- 4.2 Retrieve only product names, prices, and quantities
SELECT name, price, quantity FROM products;

-- 4.3 Retrieve products belonging to a particular category (e.g., 'Beverages')
SELECT * FROM products 
WHERE category = 'Beverages';

-- 4.4 Retrieve products whose prices are above ₦5,000
SELECT * FROM products 
WHERE price > 5000.00;

-- 4.5 Retrieve products with quantities below 10
SELECT * FROM products 
WHERE quantity < 10;


-- ==========================================================
-- 5. SORTING AND LIMITING RECORDS (ORDER BY & LIMIT)
-- ==========================================================

-- 5.1 Display products alphabetically by name (A to Z)
SELECT * FROM products 
ORDER BY name ASC;

-- 5.2 Display products from the most expensive to the cheapest
SELECT * FROM products 
ORDER BY price DESC;

-- 5.3 Retrieve the 5 cheapest products
SELECT * FROM products 
ORDER BY price ASC 
LIMIT 5;

-- 5.4 Retrieve the 3 products with the highest stock quantities
SELECT * FROM products 
ORDER BY quantity DESC 
LIMIT 3;


-- ==========================================================
-- 6. UPDATE RECORDS (UPDATE)
-- ==========================================================

-- 6.1 Update the price of a particular product (e.g., Mama Gold Rice)
UPDATE products 
SET price = 80000.00 
WHERE id = 1;

-- 6.2 Update the quantity of a product (e.g., Restocking Minimie Chin Chin)
UPDATE products 
SET quantity = 20 
WHERE id = 10;

-- 6.3 Change the category of a particular product (e.g., Moving Indomie to 'Grains & Staples')
UPDATE products 
SET category = 'Grains & Staples' 
WHERE id = 2;

-- Verify updates (Useful for your submission screenshot)
SELECT id, name, category, price, quantity FROM products WHERE id IN (1, 2, 10);


-- ==========================================================
-- 7. DELETE RECORDS (DELETE)
-- ==========================================================

-- 7.1 Delete a particular product using its ID (e.g., Deleting ID 8 - Hypo Bleach)
DELETE FROM products 
WHERE id = 8;

-- 7.2 Retrieve all products to verify that the product has been deleted
SELECT * FROM products;


