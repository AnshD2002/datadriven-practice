with data as 
  (
    select *,
  rank() over(partition by department order by salary desc) as d_rank
  from employees
  )
  select
    department,
      employee_id,
      emp_name,
      salary
  from data
  where d_rank<=10
  order by department, salary desc;
