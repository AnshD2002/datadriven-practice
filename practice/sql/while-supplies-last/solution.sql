SELECT
    p.category,
    COUNT(DISTINCT t.product_id) AS products_sold,
    SUM(t.total_amount) AS total_revenue
FROM transactions t
JOIN products p
    ON t.product_id = p.product_id
WHERE p.in_stock = TRUE
GROUP BY p.category
ORDER BY total_revenue DESC;
