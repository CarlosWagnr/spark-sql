-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## CTE – Expressões de Tabela Comuns
-- MAGIC Uma alternatina a sub queries

-- COMMAND ----------

-- selecionando apenas pagamentos feito em cartão
WITH tbl3 AS 
(SELECT
	*,
	CASE
	WHEN (payment_method LIKE '%Card%') AND (order_status IN ('Cancelled', 'Returned')) THEN 'CARD'
	WHEN (payment_method IN ('Paypal', 'UPI')) AND (order_status IN ('Cancelled', 'Returned')) THEN 'CASH'
	ELSE 'No Value' END Payment_Flag
FROM
	workspace.default.order_managed
)
SELECT * FROM tbl3
WHERE Payment_Flag = "CARD"

