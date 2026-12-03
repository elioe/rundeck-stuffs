# rundeck-stuffs

Catálogo de definiciones de jobs de [Rundeck](https://www.rundeck.com/), clasificados por categoría y con una descripción breve de qué hace cada uno, qué necesita y en qué hay que fijarse antes de importarlo.

Los jobs vienen de dos repositorios públicos (ver [Origen y atribución](#origen-y-atribución)). Se copiaron sin hacer fork, se renombraron los archivos para que sean legibles, se escribió la descripción en el campo `<description>` de cada job y se reemplazaron los tokens y datos sensibles por marcadores.

## Estructura

```
jobs/
├── basics/          Jobs mínimos (echo, hostname)
├── data-passing/    Log filters, variables data.* / export.*, padre → hijo
├── http-api/        Plugin HTTP Request, JSON, API de Rundeck
├── rundeck-admin/   ACLs, proyectos, usuarios, respaldo, acciones masivas
├── scheduling/      Cron condicional
├── orchestration/   Ejecución multi-sitio entre servidores Rundeck
├── error-handling/  Error handlers, keepgoing, ruleset
├── integrations/    Ansible, Kubernetes, SQL Runner, PagerDuty
└── templates/       Plantillas con marcadores (no importables tal cual)
catalog.json         Índice legible por máquina (archivo, job, descripción, origen)
```

Cada carpeta tiene su propio `README.md` con la descripción completa y las notas de cada job.

## Índice

| Categoría | Archivo | Descripción |
|---|---|---|
| [Básicos](jobs/basics/) | [`hello-world.xml`](jobs/basics/hello-world.xml) | Ejecuta `echo "Hello, world!"` en los nodos seleccionados. |
| [Básicos](jobs/basics/) | [`export-example.xml`](jobs/basics/export-example.xml) | Job de un solo paso (`echo`) usado como muestra de exportación de definiciones. |
| [Básicos](jobs/basics/) | [`get-hostname.xml`](jobs/basics/get-hostname.xml) | Ejecuta `hostname -a` (alias del host) en el nodo `dbhost`. |
| [Básicos](jobs/basics/) | [`report-external-ip.xml`](jobs/basics/report-external-ip.xml) | Lista el directorio de trabajo (`ls -la`). |
| [Variables y paso de datos](jobs/data-passing/) | [`capture-external-ip.xml`](jobs/data-passing/capture-external-ip.xml) | Obtiene la IPv4 pública con `curl ifconfig.co`, la captura como `data.MYIPV4` (log filter key-value-data), la reutiliza en un script inline (`@data.MYIPV4@`) con un progress badge y termina con un `echo`. |
| [Variables y paso de datos](jobs/data-passing/) | [`variable-demo.xml`](jobs/data-passing/variable-demo.xml) | Job padre: captura el hostname del nodo como dato, lo usa en un script, lo exporta (`export.hostname`), se lo pasa al job hijo VariableDemoChild como `-hostname` e imprime `export.newvar`, el valor que devuelve el hijo. |
| [Variables y paso de datos](jobs/data-passing/) | [`variable-demo-child.xml`](jobs/data-passing/variable-demo-child.xml) | Job hijo de VariableDemo: imprime la opción `hostname`, genera `data.newvar=foo` con el patrón `RUNDECK:DATA:` y lo exporta como `export.newvar` para el job padre. |
| [Integraciones](jobs/integrations/) | [`ansible-sample.xml`](jobs/integrations/ansible-sample.xml) | Ejecuta el playbook `sample.yaml` desde `/var/lib/rundeck/ansible` con el workflow step de Ansible, sin `become` y sin limitar a los nodos del job. |
| [Integraciones](jobs/integrations/) | [`db-select.xml`](jobs/integrations/db-select.xml) | Ejecuta `select * from jimmy;` contra la base MariaDB `testing` con el plugin SQL Runner. |
| [Integraciones](jobs/integrations/) | [`safe-database-restart.xml`](jobs/integrations/safe-database-restart.xml) | Runbook de remediación de MariaDB con PagerDuty: revisa el servicio, consulta el incidente y deja notas, reinicia solo si no está `active`, espera el puerto 3306, valida con una consulta SQL y resuelve el incidente. |
| [Integraciones](jobs/integrations/) | [`kubernetes-pi-job.xml`](jobs/integrations/kubernetes-pi-job.xml) | Crea un Job de Kubernetes (`batch/v1`, imagen `perl`) en el namespace `rundeck` que calcula π con 2000 dígitos, espera a que termine mostrando su log y luego lo elimina. |
| [Básicos](jobs/basics/) | [`example-job.xml`](jobs/basics/example-job.xml) | Job mínimo que ejecuta `echo hi`. |
| [Básicos](jobs/basics/) | [`job1-hostname.xml`](jobs/basics/job1-hostname.xml) | Ejecuta `hostname`. |
| [Básicos](jobs/basics/) | [`job2-hostname.xml`](jobs/basics/job2-hostname.xml) | Ejecuta `hostname`. |
| [HTTP y API](jobs/http-api/) | [`http-request-node-step.xml`](jobs/http-api/http-request-node-step.xml) | Encadena llamadas HTTP: guarda `originUrl` como dato con un script de nodo, hace GET a `/json` (httpbin), convierte `.slideshow` en variables con json-mapper y hace POST a `targetUrl/post` armando el body con ellas. |
| [HTTP y API](jobs/http-api/) | [`http-request-workflow-step.xml`](jobs/http-api/http-request-workflow-step.xml) | Igual que HttpRequest_NodeStep, pero captura `originUrl` con un script local (workflow step), así que el dato se usa sin sufijo de nodo. |
| [HTTP y API](jobs/http-api/) | [`json-to-csv.xml`](jobs/http-api/json-to-csv.xml) | Hace GET a `httpbin.org/json`, convierte `.slideshow` a CSV con json-mapper (`@csv`) y escribe la cabecera y la fila en `$HOME/output.csv` con fin de línea CRLF. |
| [HTTP y API](jobs/http-api/) | [`user-password-login.xml`](jobs/http-api/user-password-login.xml) | Prueba el login de Rundeck con usuario y contraseña haciendo POST a `/j_security_check` (credenciales de ejemplo `user1`/`user`). |
| [HTTP y API](jobs/http-api/) | [`run-job-via-api.xml`](jobs/http-api/run-job-via-api.xml) | Lanza otro job (opción `jobUUID`) con `POST /api/<v>/job/<id>/run` usando el plugin HTTP Request y un token de API. |
| [HTTP y API](jobs/http-api/) | [`remote-multivalue-option.xml`](jobs/http-api/remote-multivalue-option.xml) | Muestra una opción multivalor con valores remotos (`valuesUrl`), valores forzados y delimitador `,`. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`acl-perf-create-global-original.xml`](jobs/rundeck-admin/acl-perf-create-global-original.xml) | Prueba de rendimiento de ACLs: crea N proyectos `project-<i>` vía API, importa un job de ejemplo en cada uno, sube por proyecto una ACL de sistema completa (nodos, jobs, proyecto y Key Storage) y agrega usuarios `user<i>` a `/etc/rundeck/realm.properties` tras respaldarlo. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`acl-perf-create-global-simplified.xml`](jobs/rundeck-admin/acl-perf-create-global-simplified.xml) | Igual que la variante original, pero las reglas comunes (nodos, jobs, keys compartidas) van en un único `global.aclpolicy` con `group: [.*]`. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`acl-perf-create-on-project.xml`](jobs/rundeck-admin/acl-perf-create-on-project.xml) | Variante que carga las reglas de nodos y jobs como ACL de proyecto (`/project/<p>/acl`), la lectura del proyecto y sus keys como ACL de sistema por proyecto, y las keys compartidas en un `keys.aclpolicy` global. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`acl-perf-destroy-everything.xml`](jobs/rundeck-admin/acl-perf-destroy-everything.xml) | Limpieza de las pruebas de ACL: borra todas las ACL de sistema, elimina los proyectos `project-*` y restaura `realm.properties` desde el respaldo. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`download-acl-policies.xml`](jobs/rundeck-admin/download-acl-policies.xml) | Respaldo: lista las ACL de sistema vía API y descarga cada una en YAML a `$HOME/ACL` del servidor Rundeck. |
| [Administración de Rundeck](jobs/rundeck-admin/) | [`remove-all-jobs-from-a-project.xml`](jobs/rundeck-admin/remove-all-jobs-from-a-project.xml) | Pese al nombre, no borra jobs: con la CLI `rd` deshabilita los jobs del proyecto cuyo nombre contiene la palabra de la opción `contains` y mata sus ejecuciones en curso. |
| [Programación (cron)](jobs/scheduling/) | [`conditional-cron-updater.xml`](jobs/scheduling/conditional-cron-updater.xml) | Corre el día 1 de cada mes a las 00:00, descarga vía API la definición de MainJob y reescribe su cron: si el día 1 es domingo, lo pasa al día 8; si no, al primer domingo (`1#1`). |
| [Programación (cron)](jobs/scheduling/) | [`conditional-cron-main-job.xml`](jobs/scheduling/conditional-cron-main-job.xml) | Job objetivo cuyo cron reescribe `conditional-cron-updater`. |
| [Orquestación multi-sitio](jobs/orchestration/) | [`site-execution-main.xml`](jobs/orchestration/site-execution-main.xml) | Ejecución multi-sitio: según la opción `region` (us/uk/cn) elige el servidor Rundeck remoto (node01/02/03), lanza ahí vía API el job elegido filtrando nodos por el tag de la región, espera el resultado (`result-executions`) y muestra su salida. |
| [Orquestación multi-sitio](jobs/orchestration/) | [`site-execution-job1.xml`](jobs/orchestration/site-execution-job1.xml) | Job destino de ejemplo (`echo JOB1`) que admite ejecuciones múltiples y corre en todos los nodos. |
| [Orquestación multi-sitio](jobs/orchestration/) | [`site-execution-job2.xml`](jobs/orchestration/site-execution-job2.xml) | Job destino de ejemplo (`echo JOB2`), igual que site-execution-job1. |
| [Orquestación multi-sitio](jobs/orchestration/) | [`site-execution-globals.xml`](jobs/orchestration/site-execution-globals.xml) | Filtra los nodos por tag con la variable global `${globals.site}` y la imprime. |
| [Manejo de errores](jobs/error-handling/) | [`error-handler-keepgoing-true.xml`](jobs/error-handling/error-handler-keepgoing-true.xml) | Con `keepgoing=true`: el paso 1 falla (`exit 1`), corre el error handler y el workflow sigue con el paso 2. |
| [Manejo de errores](jobs/error-handling/) | [`error-handler-keepgoing-false.xml`](jobs/error-handling/error-handler-keepgoing-false.xml) | El mismo job con `keepgoing=false`: tras fallar el paso 1 y correr el handler, el job se detiene y el paso 2 no se ejecuta. |
| [Manejo de errores](jobs/error-handling/) | [`capture-error-log-and-fail.xml`](jobs/error-handling/capture-error-log-and-fail.xml) | Detecta la cadena `ERROR` en la salida de un script, la exporta como `export.ERROR` y, con estrategia ruleset, fuerza el fallo del job (flow-control). |
| [Plantillas](jobs/templates/) | [`JobXXXX.xml`](jobs/templates/JobXXXX.xml) | Plantilla de `importProjects.sh`: ejecuta `hostname` y espera 5 ciclos de 1 minuto. |
| [Plantillas](jobs/templates/) | [`JobXXXX.yaml`](jobs/templates/JobXXXX.yaml) | La misma plantilla JobXXXX en formato YAML. |

## Cómo importar un job

Desde la interfaz: **Jobs → Upload Definition**, elige el archivo y el formato (XML o YAML).

Con la CLI [`rd`](https://docs.rundeck.com/docs/rd-cli/):

```bash
rd jobs load -p <proyecto> -F xml -f jobs/basics/hello-world.xml
```

Antes de importar:

- Reemplaza `CHANGE_ME_API_TOKEN` por un token real, o mejor, guárdalo en **Key Storage** y referencia la ruta en una opción segura.
- Revisa los hosts de ejemplo (`node01.rundeck.local`, `dbhost`, `db.example.local`, `localhost:4440`) y ajústalos a tu entorno.
- Los jobs con UUID fijo se sobrescriben si ya existe uno con el mismo UUID. Usa `dupeOption=create` o `uuidOption=remove` si quieres una copia nueva, pero ten en cuenta que `variable-demo` y `conditional-cron-updater` referencian a otro job por su UUID.
- Los jobs de `rundeck-admin/` modifican ACLs, proyectos y `realm.properties`. Úsalos solo en un entorno de pruebas.

## Origen y atribución

| Origen | Autor | Commit | Licencia |
|---|---|---|---|
| [khudgins/rundeckplayground](https://github.com/khudgins/rundeckplayground) | Keith Hudgins | `6444dcb` | Sin licencia declarada |
| [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts) | g3nsvrv | `1cd8ffd` | GPL-3.0 |

Cada README de categoría enlaza al archivo original exacto. Los cambios respecto al original están en [NOTICE.md](NOTICE.md).

## Licencia

Este repositorio se distribuye bajo la [GNU General Public License v3.0](LICENSE) (GPL-3.0). Esto incluye la documentación, el catálogo y los archivos derivados de **Rundeck-Scripts**, que ya era GPL-3.0.

Los archivos que vienen de **rundeckplayground** no tienen licencia en su repositorio de origen, así que sus derechos siguen siendo de su autor. Se incluyen con fines de referencia y documentación, con atribución.
