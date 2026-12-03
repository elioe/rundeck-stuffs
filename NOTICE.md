# Cambios respecto a los originales

Los archivos de `jobs/` se copiaron de los repositorios de origen en los commits indicados en el README y se modificaron así:

1. **Nombre de archivo**: renombrado a kebab-case según lo que hace el job. El `<name>` del job dentro del XML **no** cambió.
2. **Descripción**: el campo `<description>` del job (o `description:` en YAML) se reemplazó por una descripción en español.
3. **Datos sensibles**: se sustituyeron por marcadores:
   - Tokens de API escritos en opciones y scripts → `CHANGE_ME_API_TOKEN`
   - Email personal en los pasos de PagerDuty → `oncall@example.com`
   - IP privada del servidor MariaDB → `db.example.local`
   - Nombre de proyecto ligado a un caso de soporte → `my-project`
   - Ruta de Key Storage específica de un cliente (`keys/<cliente>/…`) → `keys/example/service_account`

   Las credenciales de ejemplo por defecto (`admin/admin`, `user1/user`) se dejaron como están porque son parte de lo que demuestra el job.
4. **Duplicados omitidos**: no se copiaron estos archivos de rundeckplayground:

   - `rundeckplayground/Hello World-1b1f2d09-a976-45dc-9560-a7e0868d1394.xml`: duplicado de `basics/hello-world.xml` (mismo UUID)
   - `rundeckplayground/Hello World Clone.xml`: copia idéntica de `Hello World-…xml`
   - `rundeckplayground/Export example-486d0dd3-a8ba-4278-8062-34c818b0c301.xml`: duplicado de `basics/export-example.xml` (mismo UUID)
   - `rundeckplayground/Report External IP-f82c54ed-8a58-4e35-ab30-4e92d9169794.xml`: duplicado de `basics/report-external-ip.xml` (mismo UUID)
   - `rundeckplayground/Sample Kubernetes job-ccf9fab5-046d-4dad-a3d1-44df0f76fb8b.xml`: duplicado de `integrations/kubernetes-pi-job.xml` (mismo UUID)
   - `rundeckplayground/Test job-22da04a9-3825-4160-aa0b-966fd6430478.xml`: versión anterior (2 pasos) de `data-passing/capture-external-ip.xml`

El resto del contenido (pasos, opciones, plugins y UUIDs) es idéntico al original.
