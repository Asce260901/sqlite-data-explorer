-- TASK 1: Top 5 Customers by Total Spend
-- Line totals computed at the item level (quantity * unit_price),
-- rolled up through orders to each customer.
-- No status filter applied; all orders are included regardless of
-- status (see INSIGHTS.md for rationale).

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spend
FROM customers c
JOIN orders o       ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id   = o.id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;

-- TASK 2: Total Revenue by Product Category (All Orders)
-- Line totals grouped by the product's category.
-- No status filter applied; this reflects full gross revenue.

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON p.id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;
