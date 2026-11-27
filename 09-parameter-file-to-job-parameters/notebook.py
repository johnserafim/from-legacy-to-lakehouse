# Reading job parameters inside the notebook task
dt_ref = dbutils.widgets.get("dt_ref")
empresa = int(dbutils.widgets.get("empresa"))

df = spark.table("silver.folha").filter(f"dt_ref = '{dt_ref}' AND empresa = {empresa}")
