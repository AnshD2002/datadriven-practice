with ranked_data as (
  select team_name,
  svc_name+' - '+region as entry_label,
  amount,
  dense_rank() over(partition by team_name order by amount desc) as d_rank
from cost_allocs
order by team_name)
select 
  team_name,
  entry_label,
  amount
from ranked_data 
where d_rank <=3
order by team_name;
