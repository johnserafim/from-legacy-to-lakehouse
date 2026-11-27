# Lakehouse (Databricks / PySpark): one reference row per key, then join
from pyspark.sql import Window, functions as F

sind = spark.table("silver.sindicatos")      # reference (may repeat keys)
func = spark.table("silver.funcionarios")    # main table

w = Window.partitionBy("matricula").orderBy(F.desc("dt_vig"), F.desc("filial"))

ref = (sind
    .filter("vigente = 1")
    .withColumn("rn", F.row_number().over(w))
    .filter("rn = 1")
    .drop("rn"))

# Guard rail: fail loudly if the rule still leaves duplicates
dups = ref.groupBy("matricula").count().filter("count > 1")
if dups.limit(1).count() > 0:
    raise ValueError("Reference is not unique by matricula")

df = func.join(F.broadcast(ref), "matricula", "left")
