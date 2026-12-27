WITH bounce AS (
  SELECT 
    TRIM(BOTH '· ' FROM svc_name) AS clean_svc_name,
    LOWER(TRIM(author)) AS clean_author,
    LOWER(TRIM(status)) AS l_status,
    LEAD(LOWER(TRIM(status))) OVER (
      PARTITION BY LOWER(TRIM(author)) 
      ORDER BY deploy_at ASC
    ) AS lead_status
  FROM deploy_logs
)
SELECT 
  clean_svc_name AS svc_name,
  COUNT(*) AS bounce_back_count,
  COUNT(DISTINCT clean_author) AS unique_engineers
FROM bounce
WHERE l_status = 'rolled_back' 
  AND lead_status = 'success'
GROUP BY clean_svc_name
ORDER BY LOWER(clean_svc_name) ASC;
