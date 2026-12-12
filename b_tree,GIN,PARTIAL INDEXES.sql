CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price NUMERIC(10,2),
    is_active BOOLEAN,
    details JSONB
);
INSERT INTO products
(product_name, price, is_active, details)
VALUES
('Laptop', 55000, TRUE,
 '{"brand":"Dell","ram":"16GB","color":"Black"}'),

('Mobile', 25000, TRUE,
 '{"brand":"Samsung","ram":"8GB","color":"Blue"}'),

('Keyboard', 1500, TRUE,
 '{"brand":"Logitech","type":"Mechanical"}'),

('Mouse', 800, FALSE,
 '{"brand":"HP","type":"Wireless"}'),

('Monitor', 12000, TRUE,
 '{"brand":"LG","size":"24 inch"}'),

('Tablet', 30000, FALSE,
 '{"brand":"Samsung","ram":"6GB"}');
 SELECT * FROM products;
 CREATE INDEX idx_product_price
ON products USING BTREE(price);
SELECT *
FROM products
WHERE price > 10000;
CREATE INDEX idx_product_details
ON products USING GIN(details);
SELECT *
FROM products
WHERE details @> '{"brand":"Samsung"}';
SELECT *
FROM products
WHERE details @> '{"ram":"8GB"}';
SELECT *
FROM products
WHERE details ? 'color';
CREATE INDEX idx_active_products
ON products(price)
WHERE is_active = TRUE;
SELECT *
FROM products
WHERE is_active = TRUE
AND price > 10000;
EXPLAIN ANALYZE
SELECT *
FROM products
WHERE price > 10000;
EXPLAIN ANALYZE
SELECT *
FROM products
WHERE details @> '{"brand":"Samsung"}';
EXPLAIN ANALYZE
SELECT *
FROM products
WHERE is_active = TRUE
AND price > 10000;