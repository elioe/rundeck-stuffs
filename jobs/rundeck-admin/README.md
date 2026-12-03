# Administración de Rundeck

Gestión del propio Rundeck vía API/CLI: ACLs, proyectos, usuarios, respaldo y acciones masivas.

| Archivo | Job en Rundeck | Origen |
|---|---|---|
| [`acl-perf-create-global-original.xml`](acl-perf-create-global-original.xml) | create_projects_and_assign_acl_globally_original | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_globally_original.xml) |
| [`acl-perf-create-global-simplified.xml`](acl-perf-create-global-simplified.xml) | create_projects_and_assign_acl_globally_simplified | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_globally_simplified.xml) |
| [`acl-perf-create-on-project.xml`](acl-perf-create-on-project.xml) | create_projects_and_assign_acl_on_project | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/create_projects_and_assign_acl_on_project.xml) |
| [`acl-perf-destroy-everything.xml`](acl-perf-destroy-everything.xml) | destroy_everything | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/ACL_PERFORMANCE_TESTS/destroy_everything.xml) |
| [`download-acl-policies.xml`](download-acl-policies.xml) | DownloadACLpolicies | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/Backup/DownloadACLpolicies.xml) |
| [`remove-all-jobs-from-a-project.xml`](remove-all-jobs-from-a-project.xml) | RemoveAllJobsFromAProject | [Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/blob/1cd8ffd0c83295f91b172654476f7a76ee62501f/JobExamples/BulkActions/RemoveAllJobsFromAProject.xml) |

## `acl-perf-create-global-original.xml`

Prueba de rendimiento de ACLs: crea N proyectos `project-<i>` vía API, importa un job de ejemplo en cada uno, sube por proyecto una ACL de sistema completa (nodos, jobs, proyecto y Key Storage) y agrega usuarios `user<i>` a `/etc/rundeck/realm.properties` tras respaldarlo. Variante «original»: repite todas las reglas en cada proyecto.

> **Nota:** Modifica `realm.properties` en el nodo destino. Úsalo solo en laboratorio y límpialo con `acl-perf-destroy-everything.xml`.

## `acl-perf-create-global-simplified.xml`

Igual que la variante original, pero las reglas comunes (nodos, jobs, keys compartidas) van en un único `global.aclpolicy` con `group: [.*]`. Por proyecto solo se sube la lectura del proyecto y su ruta de keys.

## `acl-perf-create-on-project.xml`

Variante que carga las reglas de nodos y jobs como ACL de proyecto (`/project/<p>/acl`), la lectura del proyecto y sus keys como ACL de sistema por proyecto, y las keys compartidas en un `keys.aclpolicy` global.

## `acl-perf-destroy-everything.xml`

Limpieza de las pruebas de ACL: borra todas las ACL de sistema, elimina los proyectos `project-*` y restaura `realm.properties` desde el respaldo.

> **Nota:** ⚠️ Destructivo: elimina **todas** las ACL de sistema, no solo las creadas por las pruebas.

## `download-acl-policies.xml`

Respaldo: lista las ACL de sistema vía API y descarga cada una en YAML a `$HOME/ACL` del servidor Rundeck.

> **Nota:** Requiere `jq` y un token de API con permiso de lectura de ACLs.

## `remove-all-jobs-from-a-project.xml`

Pese al nombre, no borra jobs: con la CLI `rd` deshabilita los jobs del proyecto cuyo nombre contiene la palabra de la opción `contains` y mata sus ejecuciones en curso.

> **Nota:** Usa `admin/admin` y la ruta `/home/rundeck/rd-1.1.7` fijas en el script. El bucle `while [ -n $(...) ]` no entrecomilla la sustitución, así que puede quedarse en bucle infinito cuando ya no hay ejecuciones.
