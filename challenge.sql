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



-- TASK 2 VARIANT: Revenue by Category (Delivered Orders Only)
-- Restricts to status = 'Delivered' to show realized/confirmed revenue.
-- Compare rankings to the all-orders version in INSIGHTS.md.

SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN orders  o  ON o.id  = oi.order_id
JOIN products p ON p.id  = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;


-- TASK 3: Employees Earning Above Their Department Average
-- A derived subquery computes the average salary per department.
-- The outer query joins each employee to their department average
-- and keeps only those earning strictly more than that average.

SELECT
    e.first_name,
    e.last_name,
    d.name                        AS department,
    e.salary                      AS employee_salary,
    ROUND(dept_avg.avg_salary, 2) AS dept_avg_salary
FROM employees e
JOIN departments d ON d.id = e.department_id
JOIN (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
) dept_avg ON dept_avg.department_id = e.department_id
WHERE e.salary > dept_avg.avg_salary
ORDER BY d.name ASC, e.salary DESC;

-- TASK 4: Cities with the Most Gold Loyalty Customers
-- Counts customers labeled 'Gold', grouped by city.
-- Tie-broken alphabetically by city name.

SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city ASC;

-- TASK 4 EXTENSION: Full Loyalty Distribution by City
-- Pivots Gold / Silver / Bronze counts side-by-side per city
-- to reveal geographic loyalty patterns (see INSIGHTS.md).

SELECT
    city,
    SUM(CASE WHEN loyalty_level = 'Gold'   THEN 1 ELSE 0 END) AS gold,
    SUM(CASE WHEN loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver,
    SUM(CASE WHEN loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze
FROM customers
GROUP BY city
ORDER BY gold DESC, city ASC;
