-- Sample export data for Harish's customer report (SQLite).
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    contact_email TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE countries (
    country_id INTEGER PRIMARY KEY,
    country_name TEXT NOT NULL,
    region TEXT NOT NULL
);

CREATE TABLE exports (
    export_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    country_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    export_date TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

INSERT INTO customers (customer_id, customer_name, city, contact_email) VALUES
    (1, 'Aurora Outdoor Supply', 'Portland', 'orders@aurora.example'),
    (2, 'Aldor Corner Market', 'Bristol', 'buying@aldor.example'),
    (3, 'Aster Home Retail', 'Denver', 'purchasing@aster.example'),
    (4, 'Northstar Tools', 'Oslo', 'trade@northstar.example'),
    (5, 'Acorn Industrial Goods', 'Toronto', 'sales@acorn.example');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
    (101, 'Solar Trail Lantern', 'Outdoor lighting', 34.50),
    (102, 'Insulated Travel Flask', 'Drinkware', 22.00),
    (103, 'Bamboo Desk Organizer', 'Office supplies', 18.75),
    (104, 'Weatherproof Tool Kit', 'Tools', 59.99);

INSERT INTO countries (country_id, country_name, region) VALUES
    (201, 'Canada', 'North America'),
    (202, 'Germany', 'Europe'),
    (203, 'Japan', 'Asia'),
    (204, 'Chile', 'South America');

INSERT INTO exports
    (export_id, customer_id, product_id, country_id, quantity, export_date)
VALUES
    (1001, 1, 101, 201, 120, '2026-03-14'),
    (1002, 1, 102, 202, 80, '2026-04-02'),
    (1003, 2, 103, 203, 45, '2026-04-18'),
    (1004, 2, 101, 204, 60, '2026-05-06'),
    (1005, 3, 104, 201, 25, '2026-05-20'),
    (1006, 4, 102, 203, 30, '2026-06-01'),
    (1007, 5, 104, 202, 15, '2026-06-10');

-- Find customers whose names start with A and contain "or",
-- along with their exported products and destination countries.
SELECT
    c.customer_name,
    c.city AS customer_city,
    c.contact_email,
    p.product_name,
    p.category AS product_category,
    p.unit_price,
    co.country_name AS destination_country,
    co.region AS destination_region,
    e.quantity,
    e.export_date
FROM customers AS c
JOIN exports AS e ON e.customer_id = c.customer_id
JOIN products AS p ON p.product_id = e.product_id
JOIN countries AS co ON co.country_id = e.country_id
WHERE LOWER(c.customer_name) LIKE 'a%'
  AND LOWER(c.customer_name) LIKE '%or%'
ORDER BY c.customer_name, e.export_date, p.product_name;