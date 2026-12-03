# Sudo / run-as test

Rundeck Enterprise 4.8.0 plus an Alpine SSH node (`dummy`, host port 2222) to test sudo with the SSH node executor.

- `rundeckuser` (password `NODE_PASS`) logs in over SSH.
- A sudoers rule lets the `rundeck` group run commands as `newuser` without a password: `%rundeck ALL=(newuser) NOPASSWD:ALL`.
- Rundeck gets a custom `log4j2.properties` through remco, handy for turning up logging while testing.

Source: [sudo-test](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
