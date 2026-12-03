# Rundeck single node

One Rundeck Enterprise node (`rundeck_01`) and one database container.

- **Rundeck** is published on host port **80** (container port `RD_PORT_01`, 4440).
- **Database**: MySQL is active in `.env.example`; the PostgreSQL block is commented out right above it. Switch by commenting/uncommenting the `DB_*` and `RD_JDBC_*` blocks.
- `rundeck/remco/templates/rundeck-config-extras.properties` stores the license in the database (`rundeck.license.useStorageTree=true`).

> **Note:** `rundeck/environment.properties` also sets the S3 execution-log storage plugin pointing at `http://minio`, but this compose file has no MinIO service. Remove those `RUNDECK_PLUGIN_EXECUTIONFILESTORAGE_*` lines or use `rundeck-cluster` if you need log storage.

Source: [rundeck-single](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
