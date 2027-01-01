import dlt 
from dlt.pipeline.exceptions import PipelineStepFailed
from dlt.sources.rest_api import rest_api_source

def extraire_job_himalayas ():
    source = rest_api_source({
       "client":{
           "base_url":"https://himalayas.app/",
           "paginator":{
               "type": "cursor",
               "cursor_path": "nextCursor",   # où lire le jeton dans la réponse
               "cursor_param": "cursor"},

       },
       "resource_defaults":{
           "primary_key":"guid",
           "write_disposition":"merge",

       },
       "resources" :[{
           "name":"jobs",
           "endpoint":{
               "path":"jobs/api",
               "params":{"limit": 20},
               "data_selector":"jobs",
               "incremental":{
                   "cursor_path": "pubDate",  
                    "initial_value": 1798156800 ,
                     "row_order": "desc",}

               
           },

       }]

       })


    pipeline = dlt.pipeline(
        pipeline_name= "pipeline_himalayas",
        destination="snowflake",
        dataset_name="babayaga10"
    )

    try:
        print(pipeline.run(source))
    except PipelineStepFailed as e:
        print(f"echec à l'étape {e.step} : {e}")
        raise
    


