CREATE OR REPLACE VIEW order_totals AS
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,
    ROUND(
        SUM(
            oi.quantity * oi.unit_price - oi.discount_amount
        ),
        2
    ) AS order_total
FROM orders AS o
JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status;