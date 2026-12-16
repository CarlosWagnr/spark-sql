-- Databricks notebook source
-- MAGIC %md
-- MAGIC ### O que é o Spark SQL?
-- MAGIC
-- MAGIC O Spark SQL é um módulo do Apache Spark que permite executar consultas SQL em seus big data.
-- MAGIC
-- MAGIC É como dar ao Spark o poder do SQL!
-- MAGIC
-- MAGIC Você pode escrever consultas SQL diretamente — assim como faria em um banco de dados, mas o grande diferencial é:
-- MAGIC Ele é executado sobre o mecanismo distribuído do Spark. Por isso, é rápido e escalável.
-- MAGIC
-- MAGIC ### Por que o SparkSQL?
-- MAGIC O SQL é fácil de aprender — mesmo para quem não é programador.
-- MAGIC É excelente para análises *ad hoc* — tal como consultar um banco de dados.
-- MAGIC É amplamente utilizado por analistas, cientistas de dados e engenheiros — tudo em um único ambiente!
-- MAGIC
-- MAGIC ### Ingestão de dados
-- MAGIC Criação de volume em "/Volumes/workspace/default/raw_data" onde subiremos o arquivo "ecommerce_orders_large.csv".

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ### Pyspark
-- MAGIC

-- COMMAND ----------

-- MAGIC %python
-- MAGIC # Criação de Dataframe
-- MAGIC df = spark.read.format("csv")\
-- MAGIC     .option("header", "true")\
-- MAGIC     .option("inferSchema", "true")\
-- MAGIC     .load("/Volumes/workspace/default/raw_data")
-- MAGIC
-- MAGIC display(df)
-- MAGIC

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Temp Views VS Global Temp Views em Spark
-- MAGIC ### Temp View
-- MAGIC É uma tabela temporária que está vinculada a sessão do Spark, por tanto, é descartada quando a sessão termina.
-- MAGIC Só pode ser acessada na sessão atual. Se encerra junto com o cluster.

-- COMMAND ----------

-- MAGIC %python
-- MAGIC # Criação de uma TempView
-- MAGIC df.createOrReplaceTempView("orders_temp")

-- COMMAND ----------

-- Podemos mudar a língugagem para SQL usando o comando mágico %sql.
SELECT * FROM orders_temp;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ### Global Temp View
-- MAGIC Se encerra junto com o cluster e pode ser utilizada por outras sessões enquanto o cluster estiver ativo, ou seja, qualquer notebook anexado ao cluster poderá acessar suas exibições temporárias globais.
-- MAGIC

-- COMMAND ----------

-- MAGIC %python
-- MAGIC # Não execute em computação serverless.
-- MAGIC # Global Temp View não é suportado em computação sem servidor on 'serverless compute'.
-- MAGIC # df.createOrReplaceGlobalTempView("orders_global_temp")
-- MAGIC # SELECT * FROM global_temp.orders_global_temp;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Managed Tables vs External Tables
-- MAGIC Catálogo -> local onde fica todos os bancos de dados.
-- MAGIC
-- MAGIC Schema -> é o banco de dados, onde fica as tabelas, views, funções, etc.
-- MAGIC
-- MAGIC Metastore -> onde os metadados são armazenados. Metadados são informações sobre os dados como nome da tabela, esquema, etc. O metastore gerencia dados e metadados.
-- MAGIC
-- MAGIC Iremos utilizar o catálogo 'workspace' e o schema 'default' para criar tabelas.
-- MAGIC
-- MAGIC Caso queira criar seu próprio catálogo e schema execute este comando alterando para o nome do seu catalogo e schema desejado em uma célula sql.
-- MAGIC
-- MAGIC CREATE CATALOG nome_catalogo;
-- MAGIC
-- MAGIC CREATE SCHEMA nome_catalogo.nome_schema;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ### Managed Table
-- MAGIC Uma tabela gerenciada é quando a tabela é criada no armazenamento sob o diretório do banco de dados, que é o caso padrão.
-- MAGIC
-- MAGIC Para uma tabela gerenciada, o Hive é o proprietário dos metadados e dos dados da tabela, o que significa que ele gerencia o ciclo de vida da tabela. Portanto, quando você elimina uma tabela gerenciada, os arquivos de dados subjacentes são excluídos.
-- MAGIC
-- MAGIC #### CTAS - CREATE TABLE AS 
-- MAGIC
-- MAGIC Cria tabelas a partir de um comando SELECT a partir de dados recuperados de uma consulta.
-- MAGIC
-- MAGIC O comando CTAS infere automaticamente as informações do esquema a partir dos resultados da consulta e não oferecem suporte a declaração manual de esquema.

-- COMMAND ----------

CREATE TABLE workspace.default.order_managed 
AS
SELECT * FROM orders_temp;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Quando removemos uma tabela gerenciada, seus dados e metadados são excluídos.
-- MAGIC ```sql
-- MAGIC DROP TABLE workspace.default.order_managed ;
-- MAGIC ```
-- MAGIC Executando este comando em até 24 horas a tabela pode ser recuperada.
-- MAGIC ```sql
-- MAGIC UNDROP TABLE workspace.default.order_managed ;
-- MAGIC ```
-- MAGIC
-- MAGIC

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ### External Table
-- MAGIC Uma tabela externa é quando a tabela é criada no armazenamento fora do diretório do banco de dado em um caminho especificado pela palavra-chave LOCATION.
-- MAGIC
-- MAGIC Para tabelas externas, o Hive possui apenas os metadados da tabela, mas não os arquivos de dados. Portanto, quando você elimina uma tabela externa, os arquivos de dados subjacentes não são excluídos.
-- MAGIC

-- COMMAND ----------

CREATE TABLE workspace.default.order_external
LOCATION "abfss://sparksql@databricksete.dfs.core.windows.net/source/order_external"
AS 
SELECT * FROM orders_temp;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Dentro da pasta /source/ na sua conta da Cloud é criada a pasta com o nome e os dados da tabela.
-- MAGIC
-- MAGIC ```sql
-- MAGIC DROP TABLE sparksql_cata.sparksql_schema.order_ext
-- MAGIC ```
-- MAGIC Quando removemos uma tabela externa, somente os metadados são excluídos.

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Operações básicas em SQL

-- COMMAND ----------

-- Seleciona todos os dados da tabela.
SELECT * FROM workspace.default.order_managed

-- COMMAND ----------

-- Seleciona todos os produtos da categoria 'Fashion'
SELECT * FROM workspace.default.order_managed
WHERE product_category = 'Fashion';

-- COMMAND ----------

-- MAGIC %python
-- MAGIC # Podemos ter o mesmo resultado acima usando o SparkSQL
-- MAGIC df_test = spark.sql('''SELECT * FROM workspace.default.order_managed WHERE product_category = 'Fashion';''')
-- MAGIC df_test.display()

-- COMMAND ----------


