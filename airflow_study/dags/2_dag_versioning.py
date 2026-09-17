from airflow.sdk import dag, task

@dag(
    dag_id="versioned_dag"
)

def versioned_dag():
    @task.python # by default it is python. if you will not provide .python
    def first_task():
        print("This is first task of first dag")
        
        
    @task.python # by default it is python. if you will not provide .python
    def second_task():
        print("This is second task of first dag")
        
    @task.python # by default it is python. if you will not provide .python
    def third_task():
        print("This is third task of first dag")
        
    @task.python # by default it is python. if you will not provide .python
    def version_task():
        print("This is version task of first dag. version 2.0")

    #defining the task dependencies
    first= first_task()
    second= second_task()
    third= third_task()
    version= version_task()
    first >> second >> third >> version # this means first task will run first then second and then third
    
#Instantiating the dag
versioned_dag()