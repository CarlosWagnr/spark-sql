-- Databricks notebook source
-- MAGIC %md
-- MAGIC ## Subconsultas em SQL

-- COMMAND ----------

-- selecionando os meses em ordem crescente, categoria e o total em decrescente apenas para categoria = Home Decor;
SELECT * FROM 
	(SELECT
		month(order_date) as Order_Month,
		product_category,
		count(order_id) as total_orders
	FROM
		workspace.default.order_managed
	GROUP BY
		Order_Month, product_category
	ORDER BY Order_Month ASC, total_orders DESC
	) tbl1
WHERE 
	product_category = 'Home Decor';

-- COMMAND ----------

-- selecionando apenas o mês 5, categoria e o total em deccrescente apenas para categoria = Home Decor;
SELECT * FROM 
	(SELECT * FROM 
		(SELECT
			month(order_date) as Order_Month,
			product_category,
			count(order_id) as total_orders
		FROM
			workspace.default.order_managed
		GROUP BY
			Order_Month, product_category
		ORDER BY Order_Month ASC, total_orders DESC
		) tbl1
	WHERE 
		product_category = 'Home Decor'
	) tbl2
WHERE Order_Month = 5;

