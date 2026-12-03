# Básicos

Jobs mínimos de un paso, útiles para pruebas de conectividad, importación/exportación y como relleno.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`hello-world.xml`](hello-world.xml) | Hello World | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/1b1f2d09-a976-45dc-9560-a7e0868d1394.xml) |
| [`export-example.xml`](export-example.xml) | Export example | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/486d0dd3-a8ba-4278-8062-34c818b0c301.xml) |
| [`get-hostname.xml`](get-hostname.xml) | GetHostname | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/e6278d69-c9d5-4cb1-9d0d-04bb6deb82c1.xml) |
| [`report-external-ip.xml`](report-external-ip.xml) | Report External IP | [rundeckplayground](https://github.com/khudgins/rundeckplayground/blob/6444dcb4e6ff7298122ed9e0a243385cb4f9a6a6/f82c54ed-8a58-4e35-ab30-4e92d9169794.xml) |
| [`example-job.xml`](example-job.xml) | ExampleJob | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ExampleJob.xml) |
| [`job1-hostname.xml`](job1-hostname.xml) | Job1 | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job1.xml) |
| [`job2-hostname.xml`](job2-hostname.xml) | Job2 | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Job2.xml) |

## `hello-world.xml`

Ejecuta `echo "Hello, world!"` en los nodos seleccionados. Sirve como prueba mínima de ejecución.

## `export-example.xml`

Job de un solo paso (`echo`) usado como muestra de exportación de definiciones.

## `get-hostname.xml`

Ejecuta `hostname -a` (alias del host) en el nodo `dbhost`. Grupo Rundeck: `nodeactions`.

## `report-external-ip.xml`

Lista el directorio de trabajo (`ls -la`). El nombre promete reportar la IP externa vía ifconfig.co, pero esa lógica no está implementada.

> **Nota:** Borrador: la versión funcional está en `data-passing/capture-external-ip.xml`.

## `example-job.xml`

Job mínimo que ejecuta `echo hi`.

## `job1-hostname.xml`

Ejecuta `hostname`. Es idéntico a Job2 salvo por el UUID; sirve de relleno para pruebas de importación o referencias.

## `job2-hostname.xml`

Ejecuta `hostname`. Es idéntico a Job1 salvo por el UUID.
