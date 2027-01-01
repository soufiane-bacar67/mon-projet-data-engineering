from airflow.sdk import DAG
from airflow.providers.standard.operators.python import PythonOperator
from airflow.providers.standard.operators.bash import BashOperator
import pendulum
from datetime import datetime , timedelta

#import le module et la fonction d'extraction depuis rest_api_pipeline
from rest_api_pipeline import extraire_job_himalayas


default_arg ={
    "retries":8, # essai 8 fois 
    "retry_delay":timedelta(minutes=5) # pose entre 2 essaies

}

with DAG( 
    dag_id="etl_himalayas10",
    start_date=pendulum.datetime(2026, 12, 28, tz="UTC"),
    schedule= "0 3 * * * ", # tous les jours , ça commence par 2h 00 
    catchup=False,
    default_args=default_arg,
) as dag :

    extraire_and_load = PythonOperator(
       task_id="ingestion_load",
       python_callable=extraire_job_himalayas,
    )

    transformation = BashOperator(
        task_id= "dbt_transformation",
        bash_command= "dbt build --project-dir /opt/airflow/himalayas10 "
    )


    extraire_and_load >> transformation



