# Databricks notebook source
df = spark.read.table("databricks_catalog.bronze.regions")

# COMMAND ----------

df.display()

# COMMAND ----------

df = df.drop("_rescued_data")

# COMMAND ----------

df.write.format("delta")\
            .mode("overwrite")\
            .save("abfss://silver@storageazureprojectonesp.dfs.core.windows.net/regions")

# COMMAND ----------

# MAGIC %sql
# MAGIC CREATE TABLE IF NOT EXISTS databricks_catalog.silver.regions_silver 
# MAGIC USING DELTA 
# MAGIC LOCATION 'abfss://silver@storageazureprojectonesp.dfs.core.windows.net/regions'

# COMMAND ----------

