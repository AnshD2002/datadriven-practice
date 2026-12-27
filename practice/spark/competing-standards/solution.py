from pyspark.sql import functions as F

mlm = ml_models.alias("mlm")

window_spec = Window.partitionBy("mdl_name").orderBy(F.col("avg_acc").desc())

result = (
  mlm.groupBy("mdl_name", "framework")
  .agg(F.avg("accuracy").alias("avg_acc"))
  .withColumn("rn", F.row_number().over(window_spec))
  .filter(F.col("rn") == 1)
  .orderBy(F.col("avg_acc").desc())
  .select("mdl_name", "framework", "avg_acc")
  .limit(3)
)
