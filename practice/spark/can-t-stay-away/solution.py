us = user_sessions.alias('us')

user_counts = us.groupBy("user_id").agg(
  F.count("session_start").alias("total_sessions")
)

result = (
  user_counts.crossJoin(
    user_counts.agg(F.avg("total_sessions").alias("avg_sessions"))
  )
  .filter(F.col("total_sessions") > F.col("avg_sessions"))
  .drop("avg_sessions")
)

result.show()
