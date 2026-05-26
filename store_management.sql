CREATE DATABASE StoreDB;
CREATE SCHEMA store;
SET search_path TO store;

DROP TABLE IF EXISTS products;

CREATE TABLE products
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    CONSTRAINT chk_products_price CHECK(price>=0),
    CONSTRAINT chk_products_stock CHECK(stock>=0)
);

INSERT INTO products
(name,category,price,stock)

VALUES
    ('Laptop Dell','Electronics',1500.00,5),
    ('Chuột Logitech','Electronics',25.50,50),
    ('Bàn phím Razer','Electronics',120.00,20),
    ('Tủ lạnh LG','Home Appliances',800.00,3),
    ('Máy giặt Samsung','Home Appliances',600.00,2);

INSERT INTO products
(name,category,price,stock)
VALUES
    (
        'Điều hòa Panasonic',
        'Home Appliances',
        400.00,
        10
    );

UPDATE products
SET stock=7
WHERE name='Laptop Dell';

DELETE FROM products
WHERE stock=0;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM products
ORDER BY price ASC;

SELECT DISTINCT
    category
FROM products;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM products WHERE price BETWEEN 100 AND 1000;

SELECT
    id,
    name,
    category,
    price,
    stock
FROM products WHERE name ILIKE '%LG%' OR name ILIKE '%Samsung%';

SELECT
    id,
    name,
    category,
    price,
    stock
FROM products ORDER BY price DESC

    LIMIT 2;

SELECT
    id,
    name,
    category,
    price,
    stock

FROM products
ORDER BY price DESC
    LIMIT 2 OFFSET 1;