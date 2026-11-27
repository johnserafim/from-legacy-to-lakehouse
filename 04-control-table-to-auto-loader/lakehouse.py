# Lakehouse (Databricks): Auto Loader keeps the state in the checkpoint
origem = "/Volumes/main/raw/eventos/"            # landing folder (example)
chk = "/Volumes/main/raw/_checkpoints/eventos"  # checkpoint location (example)

(spark.readStream
    .format("cloudFiles")
    .option("cloudFiles.format", "json")
    .option("cloudFiles.schemaLocation", chk)
    .load(origem)
    .writeStream
    .option("checkpointLocation", chk)
    .trigger(availableNow=True)      # process what arrived, then stop (batch-like)
    .toTable("bronze.eventos"))
