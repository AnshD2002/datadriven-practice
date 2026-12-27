SELECT
    reply_to AS content_id,
    COUNT(DISTINCT (sender_id, channel)) AS reporter_count
FROM chat_msgs
WHERE reply_to IS NOT NULL
GROUP BY reply_to
ORDER BY content_id;
