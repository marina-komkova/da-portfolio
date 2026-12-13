# filename=churn_predictions_job.py

from pyspark.sql import SparkSession
import os

from pyspark.sql.functions import col


def main(execution_date):
    # 1. Инициализация Spark-сессии
    spark = SparkSession.builder \
        .appName("ChurnPredictions") \
        .getOrCreate()

    # 2. Чтение CSV из S3
    df_csv = spark.read.csv(
        "s3a://da-plus-dags/<LOGIN>/data/churn_predictions_final.csv",
        header=True,
        inferSchema=True
    )

    # 3. Настройка подключения к ClickHouse
    jdbc_url = "jdbc:clickhouse://<CLICKHOUSE_HOST>:8443/<DATABASE>?ssl=true&sslmode=none"
    table_name = "churn_predictions"

    # 4. Запись в ClickHouse через JDBC
    df_csv.write \
        .format("jdbc") \
        .option("url", jdbc_url) \
        .option("driver", "com.clickhouse.jdbc.ClickHouseDriver") \
        .option("dbtable", table_name) \
        .option("user", os.environ["CH_USER"]) \
        .option("password", os.environ["CH_PASSWORD"]) \
        .mode("append") \
        .save()

    # 5. Завершение Spark-сессии
    spark.stop()


if __name__ == "__main__":
    import sys
    execution_date = sys.argv[1]
    main(execution_date)
