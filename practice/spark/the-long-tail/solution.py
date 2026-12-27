from pyspark.sql import functions as F
from pyspark.sql.window import Window

# 1. Clean method casing & remove invalid/negative/null latencies
cleaned_calls = (
  api_calls
  .filter(F.col("latency").isNotNull() & (F.col("latency") > 0))
  .withColumn("method", F.upper(F.trim(F.col("method"))))
)

# 2. Rank fastest 5 per normalized method
win = Window.partitionBy("method").orderBy(F.col("latency").asc())

result = (
  cleaned_calls
  .withColumn("rn", F.row_number().over(win))
  .filter(F.col("rn") <= 5)
  .groupBy("method")
  .agg(F.round(F.avg("latency"), 2).alias("fastest_five_avg"))
  .orderBy(F.col("method").asc())
)
