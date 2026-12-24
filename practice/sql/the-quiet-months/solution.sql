WITH monthly_revenue AS (
    SELECT 
        user_id, 
        EXTRACT(YEAR FROM transaction_date) AS revenue_year, 
        EXTRACT(MONTH FROM transaction_date) AS revenue_month, 
        SUM(total_amount) AS total_revenue
    FROM transactions 
    GROUP BY 
        user_id, 
        EXTRACT(YEAR FROM transaction_date), 
        EXTRACT(MONTH FROM transaction_date)
),
lagged_revenue AS (
    SELECT 
        user_id,
        revenue_year,
        revenue_month,
        total_revenue,
        LAG(total_revenue) OVER (
            PARTITION BY user_id 
            ORDER BY revenue_year ASC, revenue_month ASC
        ) AS prev_row_revenue,
        LAG(revenue_year * 12 + revenue_month) OVER (
            PARTITION BY user_id 
            ORDER BY revenue_year ASC, revenue_month ASC
        ) AS prev_row_month_idx
    FROM monthly_revenue
)
SELECT 
    user_id,
    revenue_year,
    revenue_month,
    total_revenue,
    total_revenue - CASE 
        WHEN (revenue_year * 12 + revenue_month) - prev_row_month_idx = 1 
            THEN prev_row_revenue 
        ELSE 0 
    END AS revenue_change
FROM lagged_revenue
ORDER BY 
    user_id ASC, 
    revenue_year ASC, 
    revenue_month ASC;
