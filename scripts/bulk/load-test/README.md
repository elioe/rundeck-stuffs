# Bulk: load test (own)

Scripts to fill a Rundeck server with many projects and ACL policies through the API, and to clean up afterwards. All of them read `RD_URL` and `RD_TOKEN` from the environment; set `RD_INSECURE=1` for self-signed certificates.

| File | Description |
|---|---|
| [`create-acls.sh`](create-acls.sh) | Creates system ACL policies `name0001` … `nameNNNN` with the same admin rules. Usage: `./create-acls.sh [first] [last]`. |
| [`create-projects.sh`](create-projects.sh) | Creates empty projects `<prefix>0001` … `<prefix>NNNN`. Usage: `./create-projects.sh [first] [last] [prefix]`. |
| [`delete-projects.sh`](delete-projects.sh) | Deletes the projects created by `create-projects.sh`.<br>**Note:** Destructive. |
| [`delete-all-acls.sh`](delete-all-acls.sh) | Deletes **every** system ACL policy stored through the API, after asking for confirmation.<br>**Note:** Destructive: not limited to the policies created by `create-acls.sh`. Requires `jq`. |
