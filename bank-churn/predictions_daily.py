# filename=predictions_daily.py

from datetime import datetime
from airflow import DAG
from airflow.sensors.s3_key_sensor import S3KeySensor
from airflow.providers.yandex.operators.dataproc import DataprocCreatePysparkJobOperator


with DAG(
    dag_id='predictions_daily',
    description='Загрузка прогнозов оттока клиентов из S3 в ClickHouse',
    schedule_interval='@daily',
    start_date=datetime(2026, 11, 25),
    catchup=False,
    tags=['churn', 'diploma']
) as dag:

    wait_for_input = S3KeySensor(
        task_id='wait_for_input',
        bucket_name='da-plus-dags',
        bucket_key='<LOGIN>/data/churn_predictions_final.csv',
        aws_conn_id='s3',
        poke_interval=60,
        timeout=600,
        mode='poke'
    )

    run_pyspark = DataprocCreatePysparkJobOperator(
        task_id='run_pyspark_job',
        name='churn_predictions_job',
        cluster_id='<CLUSTER_ID>',
        args=['{{ ds }}'],
        packages=['com.clickhouse:clickhouse-jdbc:0.6.3'],
        main_python_file_uri='s3a://da-plus-dags/<LOGIN>/jobs/churn_predictions_job.py'
    )

    wait_for_input >> run_pyspark
