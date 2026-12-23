select 
    sum(total_amount) as total_revenue,
    count( distinct user_id) as unique_customers
  from transactions ;
