# Programación (cron)

Patrones de programación que el cron de Quartz no expresa directamente.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`conditional-cron-updater.xml`](conditional-cron-updater.xml) | Cron | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/Cron.xml) |
| [`conditional-cron-main-job.xml`](conditional-cron-main-job.xml) | MainJob | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ConditionalCron/MainJob.xml) |

## `conditional-cron-updater.xml`

Corre el día 1 de cada mes a las 00:00, descarga vía API la definición de MainJob y reescribe su cron: si el día 1 es domingo, lo pasa al día 8; si no, al primer domingo (`1#1`). Después reimporta el job con `dupeOption=update`. Así consigue «primer domingo del mes, salvo que sea día 1».

> **Nota:** Apunta al UUID de `conditional-cron-main-job.xml` (`5569276c-…`); importa ambos en el mismo proyecto.

## `conditional-cron-main-job.xml`

Job objetivo cuyo cron reescribe `conditional-cron-updater`. Está programado el primer domingo del mes a las 00:30 e imprime «It's working» con la fecha.
