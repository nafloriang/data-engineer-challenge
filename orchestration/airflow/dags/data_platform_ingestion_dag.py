"""Example Airflow DAG for API -> storage -> Snowpipe refresh -> dbt run."""

from datetime import datetime

from airflow import DAG
from airflow.decorators import task
from airflow.operators.bash import BashOperator


with DAG(
    dag_id="data_platform_ingestion",
    start_date=datetime(2024, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["poc", "snowpipe", "dbt"],
) as dag:

    @task
    def ingest_users_to_storage() -> str:
        """Placeholder for API extraction and upload to cloud storage."""
        return "Uploaded users JSON to gs://<bucket>/landing/users/users_{{ ds_nodash }}.json"

    @task
    def ingest_posts_to_storage() -> str:
        """Placeholder for API extraction and upload to cloud storage."""
        return "Uploaded posts JSON to gs://<bucket>/landing/posts/posts_{{ ds_nodash }}.json"

    refresh_users_pipe = BashOperator(
        task_id="refresh_users_pipe",
        bash_command=(
            "snowsql -q \"ALTER PIPE PLATFORM_DB.INGESTION.PIPE_INGEST_USERS REFRESH;\""
        ),
    )

    refresh_posts_pipe = BashOperator(
        task_id="refresh_posts_pipe",
        bash_command=(
            "snowsql -q \"ALTER PIPE PLATFORM_DB.INGESTION.PIPE_INGEST_POSTS REFRESH;\""
        ),
    )

    run_dbt = BashOperator(
        task_id="run_dbt_models",
        bash_command="cd /usr/local/airflow/include/dbt && dbt deps && dbt build",
    )

    [ingest_users_to_storage(), ingest_posts_to_storage()] >> [refresh_users_pipe, refresh_posts_pipe] >> run_dbt
