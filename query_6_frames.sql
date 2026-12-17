-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## Advanced SQL Functions

-- COMMAND ----------

-- total_order_value retorna o preço total da coluna price_per_unit em cada linha.
-- running_total retorna o preço total acumulado por linha
SELECT
	*,
	SUM(price_per_unit) OVER(ORDER BY price_per_unit ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS total_order_value,
	SUM(price_per_unit) OVER(ORDER BY price_per_unit ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM
	workspace.default.order_managed

