# Rundeck API: jobs and executions

Small helpers around jobs and executions. Server and credentials are set at the top of each script.

| File | Description |
|---|---|
| [`execute-first-sunday-except-day-1.sh`](execute-first-sunday-except-day-1.sh) | Standalone version of the script in `jobs/scheduling/conditional-cron-updater.xml`: rewrites a job's schedule to "first Sunday of the month, unless it is day 1".<br>**Note:** Original name: `execute-first-sunday-except-day-1`. |
| [`get-execution-details.sh`](get-execution-details.sh) | Prints the details (status, nodes, dates) of an execution as JSON. Usage: `./get-execution-details.sh <execution-id>`.<br>**Note:** Original name: `get-execution-log`; it returns execution details, not the log output. |
| [`get-successful-nodes.sh`](get-successful-nodes.sh) | Lists the successful nodes of every execution of a project in the last 19 days.<br>**Note:** Original name: `get-execution-node-x-time`. Project and time window are hardcoded. |
| [`print-forecast.sh`](print-forecast.sh) | Lists the jobs scheduled to run in the next 7 days across all projects (job forecast API).<br>**Note:** Original name: `print_forecast`. |
| [`run-job.sh`](run-job.sh) | Runs a job by UUID and prints the new execution. Usage: `./run-job.sh <job-uuid>`.<br>**Note:** Original name: `run-job`. |
