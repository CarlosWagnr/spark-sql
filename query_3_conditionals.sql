-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## Instruções Case-When

-- COMMAND ----------

-- Cria coluna com o tipo de pagamento (CARD ou CASH).
SELECT
	*,
	CASE
	WHEN (payment_method LIKE '%Card%') AND (order_status IN ('Cancelled', 'Returned')) THEN 'CARD'
	WHEN (payment_method IN ('PayPal', 'UPI')) AND (order_status IN ('Cancelled', 'Returned')) THEN 'CASH'
	ELSE 'No Value' END Payment_Flag
FROM
	workspace.default.order_managed;

