# Rundeck with Oracle Database

Rundeck Enterprise using **Oracle Database 18c Express Edition** as its backend.

- `oracle/` builds the database image from Oracle's official Dockerfile ([oracle/docker-images](https://github.com/oracle/docker-images), UPL 1.0). The build downloads the Oracle XE RPM from oracle.com, so it takes a while and needs `linux/amd64`.
- `scripts/create-user.sql` runs at database startup and creates the `rundeck` tablespace and the `rundeckuser` user.
- `rundeck/` adds the Oracle dialect (`RundeckOracleDialect`) and the JDBC driver to the Rundeck image.

## Oracle JDBC driver (not included)

The Rundeck image needs `rundeck/lib/ojdbc8.jar`, which is **not** in this repository because it is Oracle's binary under Oracle's own license. Download it before building:

```bash
mkdir -p rundeck/lib
curl -L -o rundeck/lib/ojdbc8.jar \
  https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/12.2.0.1/ojdbc8-12.2.0.1.jar
```

- Version used originally: **12.2.0.1**. Newer `ojdbc8` releases (19.x, 21.x) also work with 18c XE.
- Official download page: <https://www.oracle.com/database/technologies/appdev/jdbc-downloads.html>
- Maven Central: <https://central.sonatype.com/artifact/com.oracle.database.jdbc/ojdbc8>

> **Note:** `.env.example` carries extra variables (LDAP, MinIO, nginx, SSH node) copied from the other environments; this compose file only uses the `RD_*`, `DB_*` and `RD_JDBC_DRIVER` ones.

Source: [rundeck-oracle](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
