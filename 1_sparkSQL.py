# Databricks notebook source
# /// script
# [tool.databricks.environment]
# environment_version = "6"
# ///
# MAGIC %md
# MAGIC ### O que é o Spark SQL?
# MAGIC
# MAGIC O Spark SQL é um módulo do Apache Spark que permite executar consultas SQL em seus big data.
# MAGIC
# MAGIC É como dar ao Spark o poder do SQL!
# MAGIC
# MAGIC Você pode escrever consultas SQL diretamente — assim como faria em um banco de dados, mas o grande diferencial é:
# MAGIC Ele é executado sobre o mecanismo distribuído do Spark. Por isso, é rápido e escalável.
# MAGIC
# MAGIC ### Por que o SparkSQL?
# MAGIC O SQL é fácil de aprender — mesmo para quem não é programador.
# MAGIC É excelente para análises *ad hoc* — tal como consultar um banco de dados.
# MAGIC É amplamente utilizado por analistas, cientistas de dados e engenheiros — tudo em um único ambiente!
# MAGIC
# MAGIC ### Ingestão de dados
# MAGIC Criação de volume em "/Volumes/workspace/default/raw_data" onde subiremos o arquivo "ecommerce_orders_large.csv".

# COMMAND ----------

# MAGIC %md
# MAGIC ### Pyspark
# MAGIC

# COMMAND ----------

# Criação de Dataframe
df = spark.read.format("csv")\
    .option("header", "true")\
    .option("inferSchema", "true")\
    .load("/Volumes/workspace/default/raw_data")

display(df)


# COMMAND ----------

# MAGIC %md
# MAGIC ## Temp Views VS Global Temp Views em Spark
# MAGIC ### Temp View
# MAGIC É uma tabela temporária que está vinculada a sessão do Spark, por tanto, é descartada quando a sessão termina.
# MAGIC Só pode ser acessada na sessão atual. Se encerra junto com o cluster.

# COMMAND ----------

# Criação de uma TempView
df.createOrReplaceTempView("orders_temp")

# COMMAND ----------

# MAGIC %sql
# MAGIC -- Podemos mudar a língugagem para SQL usando o comando mágico %sql.
# MAGIC SELECT * FROM orders_temp;

# COMMAND ----------

# MAGIC %md
# MAGIC ### Global Temp View
# MAGIC Se encerra junto com o cluster e pode ser utilizada por outras sessões enquanto o cluster estiver ativo, ou seja, qualquer notebook anexado ao cluster poderá acessar suas exibições temporárias globais.
# MAGIC

# COMMAND ----------

# Não execute em computação serverless.
# Global Temp View não é suportado em computação sem servidor on 'serverless compute'.
# df.createOrReplaceGlobalTempView("orders_global_temp")
# SELECT * FROM global_temp.orders_global_temp;

# COMMAND ----------

# MAGIC %md
# MAGIC ## Managed Tables vs External Tables
# MAGIC Catálogo -> local onde fica todos os bancos de dados.
# MAGIC
# MAGIC Schema -> é o banco de dados, onde fica as tabelas, views, funções, etc.
# MAGIC
# MAGIC Metastore -> onde os metadados são armazenados. Metadados são informações sobre os dados como nome da tabela, esquema, etc. O metastore gerencia dados e metadados.
# MAGIC
# MAGIC Iremos utilizar o catálogo workspace e o schema default para criar tabelas.
# MAGIC
# MAGIC Caso queira criar seu próprio catálogo e schema execute este comando alterando para o nome do seu catalogo e schema desejado em uma célula sql.
# MAGIC
# MAGIC ```sql
# MAGIC CREATE CATALOG <nome_catalogo>;
# MAGIC
# MAGIC CREATE SCHEMA <nome_catalogo>.<nome_schema>;
# MAGIC ```

# COMMAND ----------

# MAGIC %md
# MAGIC ### CTAS - Create Table As Select
# MAGIC ### Managed Table (tabela gerenciada)

# COMMAND ----------

# MAGIC %sql
# MAGIC CREATE TABLE IF NOT EXISTS workspace.default.order_managed 
# MAGIC AS
# MAGIC SELECT * FROM orders_temp;

# COMMAND ----------

# MAGIC %md
# MAGIC Para visualizar a tabela, vá no catálogo de dados em workspace.default 
# MAGIC
# MAGIC Quando removemos uma tabela gerenciada, seus dados e metadados são excluídos.
# MAGIC ```sql
# MAGIC DROP TABLE workspace.default.order_managed ;
# MAGIC ```
# MAGIC Executando este comando em até 24 horas a tabela pode ser recuperada.
# MAGIC ```sql
# MAGIC UNDROP TABLE workspace.default.order_managed ;
# MAGIC ```
# MAGIC
# MAGIC

# COMMAND ----------

# MAGIC %md
# MAGIC ### External Table (tabela externa)

# COMMAND ----------



# COMMAND ----------



# COMMAND ----------

# MAGIC %sql
# MAGIC -- Caso queira criar seu próprio catálogo e schema execute este comando alterando para o seu catalogo e schema desejado
# MAGIC CREATE CATALOG <nome_catalogo>;
# MAGIC CREATE SCHEMA <nome_catalogo>.<nome_schema>;

# COMMAND ----------


