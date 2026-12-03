# Kubernetes: Enterprise Runner

A Deployment that runs one Enterprise Runner (`rundeckpro/runner:5.7.0`).

Fill `RUNNER_RUNDECK_CLIENT_ID`, `RUNNER_RUNDECK_SERVER_TOKEN` and `RUNNER_RUNDECK_SERVER_URL` with the values from **Runner Management** in Rundeck, ideally from a `Secret` instead of plain values.
