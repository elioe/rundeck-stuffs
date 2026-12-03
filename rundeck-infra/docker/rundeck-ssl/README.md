# Rundeck with HTTPS

Rundeck Enterprise serving **HTTPS directly** (no proxy) on port 4443, with a self-signed keystore generated at build time, and MySQL 5.7 as the database. Key Storage and project configuration are encrypted with `ENCRYPTION_PASSWORD`.

```bash
cp .env.example .env              # set ENCRYPTION_PASSWORD
mkdir -p license && cp /path/to/rundeckpro-license.key license/
docker compose up -d --build
```

Rundeck: <https://localhost:4443> (self-signed certificate).

- `rundeck/Dockerfile` runs `keytool` to create `etc/keystore` and `etc/truststore`; change the subject with the `SSL_DNAME` build argument, or replace the keystore with one signed by your CA.
- Rundeck reads the HTTPS settings from `server/config/ssl.properties` (passed with `-Drundeck.ssl.config`), which ships with the image and expects the keystore password `adminadmin`.
- Built and used with Rundeck Enterprise 3.2.x; for current versions check the SSL section of the Rundeck docs, or terminate TLS in a proxy as in `rundeck-cluster`.
