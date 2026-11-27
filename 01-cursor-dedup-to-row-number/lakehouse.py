# Lakehouse (Databricks / PySpark): same rule, set-based
from pyspark.sql import Window, functions as F

stg = spark.createDataFrame(
    [(101, 5000.0, "2026-11-01", 1),
     (101, 5800.0, "2026-11-10", 2),   # latest for 101
     (102, 4200.0, "2026-11-05", 3)],
    "mat INT, salario DOUBLE, dt_atualizacao STRING, id_registro INT",
).withColumn("dt_atualizacao", F.to_date("dt_atualizacao"))

w = Window.partitionBy("mat").orderBy(
    F.col("dt_atualizacao").desc(),
    F.col("id_registro").desc(),        # tie-breaker
)

dedup = (stg
    .withColumn("rn", F.row_number().over(w))
    .filter("rn = 1")
    .drop("rn"))

dedup.show()

# Same thing in Databricks SQL:
# SELECT * FROM stg_funcionarios
# QUALIFY ROW_NUMBER() OVER (
#   PARTITION BY mat ORDER BY dt_atualizacao DESC, id_registro DESC) = 1
