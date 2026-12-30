with healthy_dates as (
    select distinct
        task_name,
        logical_date
    from pipeline_runs
    where run_state in ('success', 'skipped')
),
with_previous as (
    select
        task_name,
        logical_date,
        lag(logical_date) over (
            partition by task_name
            order by logical_date
        ) as prev_healthy_date
    from healthy_dates
)
select
    task_name,
    logical_date,
    prev_healthy_date,
    logical_date - prev_healthy_date as diff
from with_previous
where logical_date - prev_healthy_date > 1
order by task_name, logical_date;
