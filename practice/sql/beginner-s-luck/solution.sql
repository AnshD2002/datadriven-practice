SELECT 
  TRIM(BOTH '· ' FROM lower(svc_name)) AS cleaned_svc_name,
  COUNT(*) AS deploy_count,
  COUNT(DISTINCT author) as first_time_deploys
FROM deploy_logs
GROUP BY TRIM(BOTH '· ' FROM lower(svc_name))
ORDER BY LOWER(cleaned_svc_name) ASC;
