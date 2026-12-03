#!/bin/sh
# Starts Vault in dev mode (in memory, KV v2 mounted at secret/) and creates
# sample secrets under secret/rundeck/keys for the Rundeck Vault Key Storage plugin.
set -e

vault server -dev &
VAULT_PID=$!

until vault status >/dev/null 2>&1; do sleep 1; done
echo "Vault $(vault version | cut -d' ' -f2) is up"

echo "Creating sample secrets under secret/rundeck/keys"
vault kv put secret/rundeck/keys/simple.secret foo=world
vault kv put secret/rundeck/keys/multiples name=admin password=admin server=rundeck
vault kv put secret/rundeck/keys/folder/another.secret test=hello
vault kv put secret/rundeck/keys/folder/multiple2 name=admin password=admin server=rundeck

# Optional: a second KV engine to test a custom secretBackend in the plugin
vault secrets enable -path=rundeckbackend -version=2 kv
vault kv put rundeckbackend/app/simple.secret foo=world
echo "Done"

wait "$VAULT_PID"
