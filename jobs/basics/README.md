# Basics

Minimal one-step jobs: connectivity smoke tests, import/export samples and filler jobs.

| File | Rundeck job name | Source |
|---|---|---|
| [`example-job.xml`](example-job.xml) | ExampleJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ExampleJob.xml) |
| [`export-example.xml`](export-example.xml) | Export example | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/486d0dd3-a8ba-4278-8062-34c818b0c301.xml) |
| [`get-hostname.xml`](get-hostname.xml) | GetHostname | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/e6278d69-c9d5-4cb1-9d0d-04bb6deb82c1.xml) |
| [`hello-world.xml`](hello-world.xml) | Hello World | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/1b1f2d09-a976-45dc-9560-a7e0868d1394.xml) |
| [`job1-hostname.xml`](job1-hostname.xml) | Job1 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job1.xml) |
| [`job2-hostname.xml`](job2-hostname.xml) | Job2 | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job2.xml) |
| [`report-external-ip.xml`](report-external-ip.xml) | Report External IP | [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/f82c54ed-8a58-4e35-ab30-4e92d9169794.xml) |
| [`log-output-stress.yaml`](log-output-stress.yaml) | Log output stress | Own lab |
| [`long-running-counter.yaml`](long-running-counter.yaml) | Long running counter | Own lab |
| [`markdown-download-link.yaml`](markdown-download-link.yaml) | Markdown download link | Own lab |
| [`windows-powershell-inline.yaml`](windows-powershell-inline.yaml) | Windows PowerShell inline script | Own lab |

## `example-job.xml`

Minimal job that runs `echo hi`.

## `export-example.xml`

Single-step job (`echo`) used as a sample of exporting job definitions.

## `get-hostname.xml`

Runs `hostname -a` (host aliases) on node `dbhost`. Rundeck group: `nodeactions`.

## `hello-world.xml`

Runs `echo "Hello, world!"` on the selected nodes. Minimal execution smoke test.

## `job1-hostname.xml`

Runs `hostname`. Identical to Job2 except for the UUID; handy as a filler job for import or job-reference tests.

## `job2-hostname.xml`

Runs `hostname`. Identical to Job1 except for the UUID.

## `report-external-ip.xml`

Lists the working directory (`ls -la`). The name promises to report the external IP via ifconfig.co, but that logic is not implemented.

> **Note:** Draft: the working version is `data-passing/capture-external-ip.xml`.

## `log-output-stress.yaml`

Prints `netstat -alv` in an endless loop and allows multiple concurrent executions, to stress log streaming, log storage, log filters (for example mask-passwords) and the UI. Kill it manually.

> **Note:** Never stops on its own: set a job timeout or kill the execution.

## `long-running-counter.yaml`

Counts from 1 to 180, one number per second (3 minutes). Handy to test kill, timeouts, live log streaming and concurrent executions. Has a disabled every-5-minutes schedule.

## `markdown-download-link.yaml`

Creates a file and prints an HTML link to download it; the render-datatype log filter renders the output as Markdown, so the link is clickable in the execution log.

> **Note:** Point the link at a web server that serves the folder where the file is written.

## `windows-powershell-inline.yaml`

Runs a command and an inline **PowerShell** script (`scriptInterpreter: powershell`, `.ps1` extension) on a Windows node through the Py-WinRM node executor.

> **Note:** The node must use the Py-WinRM (or WinRM) node executor.
