with rnk_data as (
  select employee_id,
  emp_name,
  department,
  salary,
  dense_rank() over(order by salary desc) as rnk from employees
order by salary desc)
select employee_id,
  emp_name,
  department,
  salary ,
  rnk
from rnk_data
where rnk = 3;
