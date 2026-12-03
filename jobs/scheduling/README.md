# Scheduling

Scheduling patterns that a plain Quartz cron expression cannot express.

| File | Rundeck job name | Source |
|---|---|---|
| [`conditional-cron-main-job.xml`](conditional-cron-main-job.xml) | MainJob | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/MainJob.xml) |
| [`conditional-cron-updater.xml`](conditional-cron-updater.xml) | Cron | [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/Cron.xml) |
| [`every-5-minutes.yaml`](every-5-minutes.yaml) | Every 5 minutes | Own lab |
| [`nightly-backup.yaml`](nightly-backup.yaml) | Nightly backup | Own lab |

## `conditional-cron-main-job.xml`

Target job whose schedule is rewritten by `conditional-cron-updater`. Scheduled for the first Sunday of the month at 00:30; prints "It's working" and the date.

## `conditional-cron-updater.xml`

Runs on day 1 of each month at 00:00, downloads MainJob's definition via the API and rewrites its schedule: if day 1 is a Sunday, it moves it to day 8; otherwise to the first Sunday (`1#1`). Then re-imports the job with `dupeOption=update`. The result is "first Sunday of the month, unless it is day 1".

> **Note:** Points at the UUID of `conditional-cron-main-job.xml` (`5569276c-…`); import both into the same project.

## `every-5-minutes.yaml`

Runs every 5 minutes (cron `0 0/5 * 1/1 * ? *`) on the Linux nodes.

## `nightly-backup.yaml`

Runs a backup script on every node (except an excluded list) every night at 00:05, in parallel, with a 12 h timeout, 2 retries, and an email on failure that includes the retry attempt.

> **Note:** Replace `/usr/local/sbin/backup.sh` with your backup command.
