USE shoppulse_db;

-- 1. Orders with customer, product details
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
ORDER BY o.order_date;


-- 2. Product-wise sales and profit
SELECT
    p.product_name,
    SUM(oi.quantity) AS quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    SUM(oi.quantity * (oi.unit_price - p.cost_price)) AS gross_profit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE o.order_status = 'delivered'
  AND pay.payment_status = 'paid'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;


-- 3. Monthly sales summary
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS successful_orders,
    SUM(oi.quantity) AS items_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE o.order_status = 'delivered'
  AND pay.payment_status = 'paid'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- 4. Repeat customers
SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE o.order_status = 'delivered'
  AND pay.payment_status = 'paid'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) >= 2
ORDER BY total_orders DESC;


-- 5. Payment method and status analysis
SELECT
    payment_method,
    payment_status,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method, payment_status
ORDER BY payment_method, payment_status;


-- 6. Returns by product and reason
SELECT
    p.product_name,
    r.return_reason,
    SUM(r.refund_amount) AS total_refund
FROM returns r
JOIN order_items oi ON r.item_id = oi.item_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name, r.return_reason
ORDER BY total_refund DESC;


-- 7. Products with zero successful sales
SELECT
    p.product_name,
    COALESCE(SUM(oi.quantity), 0) AS successful_quantity_sold
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o
    ON oi.order_id = o.order_id
    AND o.order_status = 'delivered'
LEFT JOIN payments pay
    ON o.order_id = pay.order_id
    AND pay.payment_status = 'paid'
WHERE pay.payment_id IS NOT NULL
   OR oi.item_id IS NULL
GROUP BY p.product_id, p.product_name
ORDER BY successful_quantity_sold;


-- 8. Profit after refunds (estimated)
SELECT
    p.product_name,
    SUM(oi.quantity * (oi.unit_price - p.cost_price)) AS gross_profit,
    COALESCE(SUM(r.refund_amount), 0) AS total_refunds,
    SUM(oi.quantity * (oi.unit_price - p.cost_price))
      - COALESCE(SUM(r.refund_amount), 0) AS profit_after_refunds
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
JOIN payments pay ON o.order_id = pay.order_id
LEFT JOIN returns r ON oi.item_id = r.item_id
WHERE o.order_status = 'delivered'
  AND pay.payment_status = 'paid'
GROUP BY p.product_id, p.product_name
ORDER BY profit_after_refunds ASC;


-- 9. Products earning above average revenue
SELECT
    product_name,
    total_revenue
FROM (
    SELECT
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    JOIN payments pay ON o.order_id = pay.order_id
    WHERE o.order_status = 'delivered'
      AND pay.payment_status = 'paid'
    GROUP BY p.product_id, p.product_name
) AS product_sales
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM (
        SELECT
            SUM(oi.quantity * oi.unit_price) AS total_revenue
        FROM order_items oi
        JOIN orders o ON oi.order_id = o.order_id
        JOIN payments pay ON o.order_id = pay.order_id
        WHERE o.order_status = 'delivered'
          AND pay.payment_status = 'paid'
        GROUP BY oi.product_id
    ) AS average_sales
)
ORDER BY total_revenue DESC;


-- 10. Product revenue categories using CASE
SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    CASE
        WHEN SUM(oi.quantity * oi.unit_price) >= 4000 THEN 'High'
        WHEN SUM(oi.quantity * oi.unit_price) >= 2000 THEN 'Medium'
        ELSE 'Low'
    END AS revenue_category
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
JOIN payments pay ON o.order_id = pay.order_id
WHERE o.order_status = 'delivered'
  AND pay.payment_status = 'paid'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;