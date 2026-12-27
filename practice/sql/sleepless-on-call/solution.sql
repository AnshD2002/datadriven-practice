SELECT 
    svc_name,
    COUNT(*) AS total_count,
    SUM(CASE WHEN LOWER(severity) = 'critical' THEN 1 ELSE 0 END) AS critical_count,
    SUM(CASE WHEN LOWER(severity) = 'high' THEN 1 ELSE 0 END) AS high_count,
    SUM(CASE WHEN LOWER(ack_by) is null  then 1 else 0 end)AS unacked_count
FROM alert_events
GROUP BY svc_name
order by total_count desc;
