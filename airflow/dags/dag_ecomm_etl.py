"""
E-commerce ETL Pipeline DAG

This DAG orchestrates the complete ETL process for e-commerce analytics:
1. Extract data from various sources
2. Transform and clean the data
3. Load into data warehouse
4. Perform data quality checks
"""

from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.sql import SQLExecuteQueryOperator
from airflow.providers.amazon.aws.operators.s3 import S3ListOperator
from airflow.providers.amazon.aws.transfers.s3_to_sql import S3ToSqlOperator

default_args = {
    'owner': 'data-engineering',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'email_on_failure': True,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

dag = DAG(
    'ecomm_etl_pipeline',
    default_args=default_args,
    description='E-commerce ETL pipeline for analytics',
    schedule_interval='0 2 * * *',  # Daily at 2 AM
    catchup=False,
    tags=['ecommerce', 'etl', 'analytics'],
)

# Task 1: Check for new data files in S3
check_s3_data = S3ListOperator(
    task_id='check_s3_data',
    bucket='{{ var.value.s3_bucket_name }}',
    prefix='raw/orders/',
    aws_conn_id='aws_default',
    dag=dag,
)

# Task 2: Stage orders data
stage_orders = SQLExecuteQueryOperator(
    task_id='stage_orders',
    sql='include/sql/transform/stage_orders.sql',
    conn_id='postgres_default',
    dag=dag,
)

# Task 3: Upsert dimension tables
upsert_dimensions = SQLExecuteQueryOperator(
    task_id='upsert_dimensions',
    sql='include/sql/transform/upsert_dimensions.sql',
    conn_id='postgres_default',
    dag=dag,
)

# Task 4: Upsert fact orders
upsert_fact_orders = SQLExecuteQueryOperator(
    task_id='upsert_fact_orders',
    sql='include/sql/transform/upsert_fact_orders.sql',
    conn_id='postgres_default',
    dag=dag,
)

# Task 5: Data quality checks
dq_row_counts = SQLExecuteQueryOperator(
    task_id='dq_row_counts',
    sql='include/sql/quality/row_counts.sql',
    conn_id='postgres_default',
    dag=dag,
)

dq_not_nulls = SQLExecuteQueryOperator(
    task_id='dq_not_nulls',
    sql='include/sql/quality/not_nulls.sql',
    conn_id='postgres_default',
    dag=dag,
)

dq_fk_integrity = SQLExecuteQueryOperator(
    task_id='dq_fk_integrity',
    sql='include/sql/quality/fk_integrity.sql',
    conn_id='postgres_default',
    dag=dag,
)

# Task 6: Generate daily summary
generate_summary = PythonOperator(
    task_id='generate_summary',
    python_callable=lambda: print("Daily ETL pipeline completed successfully"),
    dag=dag,
)

# Define task dependencies
check_s3_data >> stage_orders
stage_orders >> upsert_dimensions
upsert_dimensions >> upsert_fact_orders
upsert_fact_orders >> [dq_row_counts, dq_not_nulls, dq_fk_integrity]
[dq_row_counts, dq_not_nulls, dq_fk_integrity] >> generate_summary
