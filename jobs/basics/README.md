# Basics

Minimal one-step jobs: connectivity smoke tests, import/export samples and filler jobs.

| File | Rundeck job name | Source |
|---|---|---|
| [`hello-world.xml`](hello-world.xml) | Hello World | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/1b1f2d09-a976-45dc-9560-a7e0868d1394.xml) |
| [`export-example.xml`](export-example.xml) | Export example | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/486d0dd3-a8ba-4278-8062-34c818b0c301.xml) |
| [`get-hostname.xml`](get-hostname.xml) | GetHostname | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/e6278d69-c9d5-4cb1-9d0d-04bb6deb82c1.xml) |
| [`report-external-ip.xml`](report-external-ip.xml) | Report External IP | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/f82c54ed-8a58-4e35-ab30-4e92d9169794.xml) |
| [`example-job.xml`](example-job.xml) | ExampleJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ExampleJob.xml) |
| [`job1-hostname.xml`](job1-hostname.xml) | Job1 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job1.xml) |
| [`job2-hostname.xml`](job2-hostname.xml) | Job2 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job2.xml) |

## `hello-world.xml`

Runs `echo "Hello, world!"` on the selected nodes. Minimal execution smoke test.

## `export-example.xml`

Single-step job (`echo`) used as a sample of exporting job definitions.

## `get-hostname.xml`

Runs `hostname -a` (host aliases) on node `dbhost`. Rundeck group: `nodeactions`.

## `report-external-ip.xml`

Lists the working directory (`ls -la`). The name promises to report the external IP via ifconfig.co, but that logic is not implemented.

> **Note:** Draft: the working version is `data-passing/capture-external-ip.xml`.

## `example-job.xml`

Minimal job that runs `echo hi`.

## `job1-hostname.xml`

Runs `hostname`. Identical to Job2 except for the UUID; handy as a filler job for import or job-reference tests.

## `job2-hostname.xml`

Runs `hostname`. Identical to Job1 except for the UUID.
