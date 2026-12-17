-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## Agregações em SQL

-- COMMAND ----------

-- selecionando os meses em ordem crescente, categorias e o total em decrescente.
SELECT
  month(order_date) as Order_Month,
  product_category,
  count(order_id) as total_orders
FROM
  workspace.default.order_managed
GROUP BY
  Order_Month,
  product_category
ORDER BY
  Order_Month ASC,
  total_orders DESC;
