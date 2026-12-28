from pyspark.sql import functions as F

# 1. Filter products first so unrated/zero-rated items aren't shuffled
rated_p = products.filter(
  F.col("rating").isNotNull() & (F.col("rating") != 0)
)

# 2. Pre-aggregate revenue per product to prevent 1-to-many fan-out
t_agg = transactions.groupBy("product_id").agg(
  F.sum("total_amount").alias("prod_revenue")
)

# 3. Join 1-to-1 and compute category metrics
result = (
  rated_p.join(t_agg, on="product_id", how="left")
  .groupBy("category")
  .agg(
    F.avg("rating").alias("avg_rating"),
    F.coalesce(F.sum("prod_revenue"), F.lit(0.0)).alias("total_revenue")
  )
)
