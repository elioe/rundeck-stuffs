# Manejo de errores

Error handlers, `keepgoing` y estrategia ruleset para controlar cuándo falla un job.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`error-handler-keepgoing-true.xml`](error-handler-keepgoing-true.xml) | BugJob | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/BugJob.xml) |
| [`error-handler-keepgoing-false.xml`](error-handler-keepgoing-false.xml) | NormalJobBehaviour | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ErrorHandlerBug/NormalJobBehaviour.xml) |
| [`capture-error-log-and-fail.xml`](capture-error-log-and-fail.xml) | CaptureErrorLogAndFail | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RuleSets/CaptureErrorLogAndFail.xml) |

## `error-handler-keepgoing-true.xml`

Con `keepgoing=true`: el paso 1 falla (`exit 1`), corre el error handler y el workflow sigue con el paso 2. Se usó para reproducir un posible bug de error handlers.

> **Nota:** Nombre original del job: `BugJob`.

## `error-handler-keepgoing-false.xml`

El mismo job con `keepgoing=false`: tras fallar el paso 1 y correr el handler, el job se detiene y el paso 2 no se ejecuta. Sirve de comparación con BugJob.

> **Nota:** Nombre original del job: `NormalJobBehaviour`.

## `capture-error-log-and-fail.xml`

Detecta la cadena `ERROR` en la salida de un script, la exporta como `export.ERROR` y, con estrategia ruleset, fuerza el fallo del job (flow-control). Permite fallar el job aunque el script termine con código 0.

> **Nota:** Requiere la estrategia ruleset (Rundeck Enterprise/PagerDuty Process Automation).
