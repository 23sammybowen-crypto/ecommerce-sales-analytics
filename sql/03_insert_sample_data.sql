INSERT INTO categories (category_name)
VALUES
    ('Electronics'),
    ('Home and Kitchen'),
    ('Clothing'),
    ('Fitness');

INSERT INTO customers (
    first_name,
    last_name,
    email,
    city,
    state
)
VALUES
    ('Ava', 'Johnson', 'ava@example.com', 'Atlanta', 'GA'),
    ('Liam', 'Carter', 'liam@example.com', 'Dahlonega', 'GA'),
    ('Sophia', 'Williams', 'sophia@example.com', 'Charlotte', 'NC'),
    ('Noah', 'Brown', 'noah@example.com', 'Orlando', 'FL');

INSERT INTO products (
    category_id,
    product_name,
    sku,
    unit_price,
    unit_cost,
    inventory_quantity
)
VALUES
    (1, 'Wireless Headphones', 'ELEC-001', 89.99, 41.00, 100),
    (1, 'USB-C Charger', 'ELEC-002', 29.99, 10.00, 250),
    (2, 'Coffee Maker', 'HOME-001', 79.99, 37.50, 75),
    (3, 'Running Shirt', 'CLOTH-001', 34.99, 12.00, 150),
    (4, 'Resistance Bands', 'FIT-001', 24.99, 7.50, 200);

INSERT INTO orders (
    customer_id,
    order_date,
    order_status,
    shipping_city,
    shipping_state
)
VALUES
    (1, '2026-01-15 10:30:00-05', 'delivered', 'Atlanta', 'GA'),
    (2, '2026-02-02 14:15:00-05', 'delivered', 'Dahlonega', 'GA'),
    (1, '2026-02-21 09:00:00-05', 'shipped', 'Atlanta', 'GA'),
    (3, '2026-03-05 16:45:00-05', 'cancelled', 'Charlotte', 'NC');

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_amount
)
VALUES
    (1, 1, 1, 89.99, 0),
    (1, 2, 2, 29.99, 5.00),
    (2, 3, 1, 79.99, 10.00),
    (2, 5, 2, 24.99, 0),
    (3, 4, 3, 34.99, 15.00),
    (4, 1, 1, 89.99, 0);