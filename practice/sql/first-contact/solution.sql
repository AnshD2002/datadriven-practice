with normalized_calls as (
    select
      user_id,
      call_id,
      call_time,
      status,
      latency,
      '/' || regexp_replace(
        trim(both '/' from lower(regexp_replace(endpoint, '[^a-zA-Z0-9/_-]', '', 'g'))),
        '/+',
        '/',
        'g'
      ) as endpoint
    from api_calls
    where latency is not null and user_id is not null
),
first_call as (
    select
      endpoint,
      latency,
      row_number() over(
        partition by user_id, endpoint
        order by call_time asc, call_id asc
      ) as rn
    from normalized_calls
)
select
  endpoint,
  round(avg(latency)::numeric, 2) as avg_initial_call_latency
from first_call
where rn = 1
group by endpoint
order by avg_initial_call_latency desc;
