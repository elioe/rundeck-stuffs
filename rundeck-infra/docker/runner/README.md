# Enterprise Runner (standalone)

A single Enterprise Runner container that connects to an existing Rundeck.

1. In Rundeck, create a runner (**Project Settings → Runner Management**, or the API) and copy its ID and token.
2. Fill `RUNNER_ID`, `RUNNER_TOKEN` and `RD_URL` in `.env`.
3. `docker compose up -d --build`

The image adds `python3`, `pywinrm` (CredSSP, Kerberos) and `requests-kerberos` so the runner can reach Windows nodes. JMX is exposed on port 9010 **without authentication**; do not publish that port outside a lab.

Source: [runner](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
