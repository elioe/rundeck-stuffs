# Orquestación multi-sitio

Lanzar jobs en otros servidores Rundeck según región/sitio y recoger su resultado.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`site-execution-main.xml`](site-execution-main.xml) | MainJob | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/MainJob.xml) |
| [`site-execution-job1.xml`](site-execution-job1.xml) | Job1 | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job1.xml) |
| [`site-execution-job2.xml`](site-execution-job2.xml) | Job2 | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/Job2.xml) |
| [`site-execution-globals.xml`](site-execution-globals.xml) | newjob | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/SiteExecution/newjob.xml) |

## `site-execution-main.xml`

Ejecución multi-sitio: según la opción `region` (us/uk/cn) elige el servidor Rundeck remoto (node01/02/03), lanza ahí vía API el job elegido filtrando nodos por el tag de la región, espera el resultado (`result-executions`) y muestra su salida.

> **Nota:** La lista de jobs sale de `file:/home/rundeck/list.json`. Requiere los plugins HTTP Request y result-executions.

## `site-execution-job1.xml`

Job destino de ejemplo (`echo JOB1`) que admite ejecuciones múltiples y corre en todos los nodos. Se lanza en remoto desde site-execution-main.

## `site-execution-job2.xml`

Job destino de ejemplo (`echo JOB2`), igual que site-execution-job1.

## `site-execution-globals.xml`

Filtra los nodos por tag con la variable global `${globals.site}` y la imprime. Muestra cómo dirigir un job a un sitio usando variables globales del proyecto.

> **Nota:** Nombre original del job: `newjob`. Requiere definir `globals.site` en la configuración del proyecto.
