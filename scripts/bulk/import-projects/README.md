# Bulk: project and job import

Load-testing helper that fills a Rundeck server with projects and scheduled jobs. Settings live in `config`.

| File | Description |
|---|---|
| [`config`](config) | Server URL, API token, API version, project prefix, number of projects (`amountProjects`) and jobs per project (`amountJobs`). |
| [`importProjects.sh`](importProjects.sh) | Creates `amountProjects` projects named `<prefix>-ProjectNNNN` and imports `amountJobs` jobs into each from `JobXXXX.yaml`, spreading their schedules across the minutes of the hour.<br>**Note:** The upstream script imported jobs into a hardcoded `<user>-ProjectNNNN` project; it now uses `$projectName`. |
| [`removeProjects.sh`](removeProjects.sh) | Deletes the projects created by `importProjects.sh`.<br>**Note:** Destructive. |
| [`template.project`](template.project) | Minimal project definition used by `importProjects.sh`. |
| [`JobXXXX.yaml`](JobXXXX.yaml) | Job template: runs `hostname`, then waits 5 cycles of 1 minute. Scheduled every 5 minutes with an offset `YYYY`.<br>**Note:** Not importable as-is: `XXXX` and `YYYY` are placeholders. |
| [`JobXXXX.xml`](JobXXXX.xml) | The same job template in XML.<br>**Note:** Not used by the script. |
