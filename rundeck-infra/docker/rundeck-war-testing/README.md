# Rundeck WAR testing

Runs a **`rundeck.war` you provide** on Rocky Linux 9 + OpenJDK 11, against a MySQL container. Useful to test a specific build or reproduce an issue with a customer-like database.

1. Put `rundeck.war` in `rundeck/`.
2. Optional: put a `dump.sql.gz` in `mysql/` and uncomment the two `COPY`/`RUN` lines in `mysql/Dockerfile` to load it on first start.
3. `docker compose up -d --build`

The Rundeck image runs `--installonly`, then rewrites `rundeck-config.properties` to use the MySQL datasource and database-backed Key Storage. It includes `strace`/`procps` and the container gets `SYS_PTRACE` for debugging.

Source: [rundeck-war-testing](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
