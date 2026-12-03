# Multi-site orchestration

Triggering jobs on other Rundeck servers by region/site and collecting their results.

| File | Rundeck job name | Source |
|---|---|---|
| [`site-execution-main.xml`](site-execution-main.xml) | MainJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/MainJob.xml) |
| [`site-execution-job1.xml`](site-execution-job1.xml) | Job1 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job1.xml) |
| [`site-execution-job2.xml`](site-execution-job2.xml) | Job2 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job2.xml) |
| [`site-execution-globals.xml`](site-execution-globals.xml) | newjob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/newjob.xml) |

## `site-execution-main.xml`

Multi-site execution: based on option `region` (us/uk/cn) it picks the remote Rundeck server (node01/02/03), triggers the chosen job there via the API filtering nodes by the region tag, waits for the result (`result-executions`) and shows its output.

> **Note:** The job list comes from `file:/home/rundeck/list.json`. Requires the HTTP Request and result-executions plugins.

## `site-execution-job1.xml`

Sample target job (`echo JOB1`) that allows multiple executions and runs on all nodes. Triggered remotely by site-execution-main.

## `site-execution-job2.xml`

Sample target job (`echo JOB2`), same as site-execution-job1.

## `site-execution-globals.xml`

Filters nodes by tag with the global variable `${globals.site}` and prints it. Shows how to target a site using project global variables.

> **Note:** Original job name: `newjob`. Requires `globals.site` to be defined in the project configuration.
