# HTTP y API

Llamadas HTTP con el plugin HTTP Request, transformación de JSON y uso de la API de Rundeck.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`http-request-node-step.xml`](http-request-node-step.xml) | HttpRequest_NodeStep | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_NodeStep.xml) |
| [`http-request-workflow-step.xml`](http-request-workflow-step.xml) | HttpRequest_WorkflowStep | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/HttpRequest_WorkflowStep.xml) |
| [`json-to-csv.xml`](json-to-csv.xml) | JSONtoCSV | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/JSONtoCSV.xml) |
| [`user-password-login.xml`](user-password-login.xml) | UserPasswordLogin | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ApiCalls/UserPasswordLogin.xml) |
| [`run-job-via-api.xml`](run-job-via-api.xml) | ApiCall | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/ApiCall.xml) |
| [`remote-multivalue-option.xml`](remote-multivalue-option.xml) | RemoteMultiValueOptionTest | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/RemoteMultiValueOption/RemoteMultiValueOptionTest.xml) |

## `http-request-node-step.xml`

Encadena llamadas HTTP: guarda `originUrl` como dato con un script de nodo, hace GET a `/json` (httpbin), convierte `.slideshow` en variables con json-mapper y hace POST a `targetUrl/post` armando el body con ellas. Avisa por email en éxito o fallo.

> **Nota:** El GET referencia el dato con sufijo de nodo (`${data.OriginURL@node01.rundeck.local}`). Requiere el plugin HTTP Request (edu.ohio.ais) y el log filter json-mapper.

## `http-request-workflow-step.xml`

Igual que HttpRequest_NodeStep, pero captura `originUrl` con un script local (workflow step), así que el dato se usa sin sufijo de nodo. No envía notificaciones.

## `json-to-csv.xml`

Hace GET a `httpbin.org/json`, convierte `.slideshow` a CSV con json-mapper (`@csv`) y escribe la cabecera y la fila en `$HOME/output.csv` con fin de línea CRLF.

## `user-password-login.xml`

Prueba el login de Rundeck con usuario y contraseña haciendo POST a `/j_security_check` (credenciales de ejemplo `user1`/`user`).

## `run-job-via-api.xml`

Lanza otro job (opción `jobUUID`) con `POST /api/<v>/job/<id>/run` usando el plugin HTTP Request y un token de API.

## `remote-multivalue-option.xml`

Muestra una opción multivalor con valores remotos (`valuesUrl`), valores forzados y delimitador `,`. El paso solo hace `echo HELLO`.

> **Nota:** Necesita un endpoint que devuelva la lista de valores (en el original, `node01.rundeck.local:1234/index.php`).
