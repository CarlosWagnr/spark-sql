-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## Window Functions
-- MAGIC <p>Usado para operações linha por linha.</p>
-- MAGIC <p>Rank() função de classificação</p>
-- MAGIC <p>Dense_Rank() e Row_Number()</p>

-- COMMAND ----------

SELECT
	price_per_unit,
	Rank() over(order by price_per_unit desc) as rank,
	Dense_Rank() over(order by price_per_unit desc) as dense_rank,
	Row_Number() over(order by price_per_unit desc) as row_number
FROM
	workspace.default.order_managed;


-- COMMAND ----------


