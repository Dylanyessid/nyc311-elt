from airflow.sdk import dag, task
from airflow.providers.standard.operators.bash import BashOperator
import pendulum
@dag(
    dag_id="process_nyc",
    schedule="0 3 * * *",
    start_date=pendulum.datetime(2026, 12, 9, tz="UTC"),
    catchup=False,
    default_args={
        "retries":2
    }
)
def process_nyc():

    init_echo_task = BashOperator(
        task_id="init_echo_task",
        bash_command="echo 'Processing:  {{ macros.ds_add(ds, -1) }}'"
    )

    ingest_task = BashOperator(
        task_id="ingest_task",
        bash_command="/opt/nyc311-venv/bin/nyc311-ingest --date {{ macros.ds_add(ds, -1) }}"
    )

    load_task = BashOperator(
        task_id="load_task",
        bash_command="/opt/nyc311-venv/bin/nyc311-load"
    )

    dbt_build_task = BashOperator(
        task_id="dbt_build_task",
        bash_command="/opt/nyc311-venv/bin/dbt build --project-dir /opt/nyc311/dbt --profiles-dir /opt/nyc311/dbt"
    )

    init_echo_task >> ingest_task >> load_task >> dbt_build_task


process_nyc()


