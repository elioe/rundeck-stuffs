# Scheduling

Scheduling patterns that a plain Quartz cron expression cannot express.

| File | Rundeck job name | Source |
|---|---|---|
| [`conditional-cron-main-job.xml`](conditional-cron-main-job.xml) | MainJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/MainJob.xml) |
| [`conditional-cron-updater.xml`](conditional-cron-updater.xml) | Cron | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/Cron.xml) |
| [`every-5-minutes.yaml`](every-5-minutes.yaml) | Every 5 minutes | Own lab |
| [`nightly-backup.yaml`](nightly-backup.yaml) | Nightly backup | Own lab |

## `conditional-cron-main-job.xml`

Target job of the conditional-cron pattern: runs on the first Sunday of the month at 00:30 and prints the date.

## `conditional-cron-updater.xml`

On day 1 of each month, rewrites MainJob's schedule to the first Sunday, or to day 8 when day 1 is a Sunday.

> **Note:** Points at the UUID of `conditional-cron-main-job.xml` (`5569276c-…`); import both into the same project.

## `every-5-minutes.yaml`

Prints a test message every 5 minutes on the Linux nodes, as a minimal scheduled job.

## `nightly-backup.yaml`

Runs the backup script on every node every night at 00:05, in parallel, with a timeout, retries and a failure email.

> **Note:** Replace `/usr/local/sbin/backup.sh` with your backup command.
