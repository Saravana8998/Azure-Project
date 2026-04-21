# Databricks notebook source
from pyspark.sql.functions import * 
from pyspark.sql.types import * 

# COMMAND ----------

# MAGIC %md
# MAGIC ### **Data Reading**

# COMMAND ----------

df = spark.read.format("parquet")\
          .load("abfss://bronze@storageazureprojectonesp.dfs.core.windows.net/products")

# COMMAND ----------

df.display()

# COMMAND ----------

df = df.drop("_rescued_data")

# COMMAND ----------

df = df.withColumn("discounted_price",col("price")*0.90)
df.display()

# COMMAND ----------

df = df.withColumn("brand",upper(col("brand")))
df.display()

# COMMAND ----------

df.write.format("delta")\
            .mode("overwrite")\
            .option("path","abfss://silver@storageazureprojectonesp.dfs.core.windows.net/products")\
            .save()

# COMMAND ----------

# MAGIC %sql
# MAGIC CREATE TABLE IF NOT EXISTS databricks_catalog.silver.products_silver 
# MAGIC USING DELTA 
# MAGIC LOCATION 'abfss://silver@storageazureprojectonesp.dfs.core.windows.net/products'
# MAGIC TBLPROPERTIES (delta.enableChangeDataFeed = true)