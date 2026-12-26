select * 
  from products as p
  left join transactions as t 
  on p.product_id = t.product_id
  where t.product_id is null;
