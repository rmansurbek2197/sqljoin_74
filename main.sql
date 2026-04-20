SELECT 
    c.customer_id,
    c.customer_name,
    SUM(oi.order_total) AS total_spent,
    COUNT(oi.order_id) AS number_of_orders,
    AVG(oi.order_total) AS average_order_value,
    MAX(oi.order_date) AS last_order_date,
    MIN(oi.order_date) AS first_order_date,
    DATEDIFF(MAX(oi.order_date), MIN(oi.order_date)) AS retention_period
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
WHERE 
    c.customer_id IN (
        SELECT 
            customer_id
        FROM 
            customers
        WHERE 
            customer_since < '2018-01-01'
    )
AND 
    o.order_total > 100
AND 
    oi.product_id IN (
        SELECT 
            product_id
        FROM 
            products
        WHERE 
            product_category = 'Electronics'
    )
GROUP BY 
    c.customer_id, c.customer_name
HAVING 
    COUNT(oi.order_id) > 5
AND 
    AVG(oi.order_total) > 200
ORDER BY 
    total_spent DESC;

SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.order_total) AS total_revenue,
    COUNT(oi.order_id) AS number_of_orders,
    AVG(oi.order_total) AS average_order_value,
    MAX(oi.order_date) AS last_order_date,
    MIN(oi.order_date) AS first_order_date,
    DATEDIFF(MAX(oi.order_date), MIN(oi.order_date)) AS retention_period
FROM 
    products p
JOIN 
    order_items oi ON p.product_id = oi.product_id
JOIN 
    orders o ON oi.order_id = o.order_id
JOIN 
    customers c ON o.customer_id = c.customer_id
WHERE 
    p.product_category = 'Electronics'
AND 
    c.customer_since < '2018-01-01'
AND 
    o.order_total > 100
GROUP BY 
    p.product_id, p.product_name
HAVING 
    COUNT(oi.order_id) > 10
AND 
    AVG(oi.order_total) > 500
ORDER BY 
    total_revenue DESC;

SELECT 
    m.month,
    SUM(oi.order_total) AS total_revenue,
    COUNT(oi.order_id) AS number_of_orders,
    AVG(oi.order_total) AS average_order_value,
    MAX(oi.order_date) AS last_order_date,
    MIN(oi.order_date) AS first_order_date,
    DATEDIFF(MAX(oi.order_date), MIN(oi.order_date)) AS retention_period
FROM 
    (
        SELECT 
            EXTRACT(MONTH FROM order_date) AS month,
            order_id,
            order_total,
            order_date
        FROM 
            orders
    ) m
JOIN 
    order_items oi ON m.order_id = oi.order_id
JOIN 
    customers c ON m.order_id = c.customer_id
WHERE 
    c.customer_since < '2018-01-01'
AND 
    m.order_total > 100
GROUP BY 
    m.month
HAVING 
    COUNT(oi.order_id) > 20
AND 
    AVG(oi.order_total) > 1000
ORDER BY 
    total_revenue DESC;