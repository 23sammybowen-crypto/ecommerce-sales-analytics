--Month over month growth--
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date)::date AS sales_month,
        SUM(order_total) AS revenue
    FROM order_totals
    WHERE order_status NOT IN ('cancelled', 'refunded')
    GROUP BY DATE_TRUNC('month', order_date)
),
sales_with_previous_month AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (ORDER BY sales_month) AS previous_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0)
        * 100,
        2
    ) AS growth_percentage
FROM sales_with_previous_month
ORDER BY sales_month;