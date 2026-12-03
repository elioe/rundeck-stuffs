# Vault (dev) for Rundeck Key Storage

HashiCorp Vault in **dev mode** with sample secrets, to test the [Rundeck Vault Storage plugin](https://github.com/rundeck-plugins/vault-storage) without a real Vault.

On start, `run.sh` creates:

| Path | Content |
|---|---|
| `secret/rundeck/keys/simple.secret` | `foo=world` |
| `secret/rundeck/keys/multiples` | `name`, `password`, `server` |
| `secret/rundeck/keys/folder/another.secret` | `test=hello` |
| `secret/rundeck/keys/folder/multiple2` | `name`, `password`, `server` |
| `rundeckbackend/app/simple.secret` | `foo=world` (second KV engine, for a custom `secretBackend`) |

```bash
cp .env.example .env
docker compose up -d --build
docker compose logs -f vault
```

Vault UI and API: <http://localhost:8200> (token from `VAULT_TOKEN`).

## Rundeck configuration

Add to `rundeck-config.properties` (or the equivalent `RUNDECK_*` environment variables) to mount Vault under `keys/vault`:

```properties
rundeck.storage.provider.2.type=vault-storage
rundeck.storage.provider.2.path=keys/vault
rundeck.storage.provider.2.removePathPrefix=true
rundeck.storage.provider.2.config.address=http://vault:8200
rundeck.storage.provider.2.config.token=rundeck-lab-token
rundeck.storage.provider.2.config.prefix=rundeck
rundeck.storage.provider.2.config.secretBackend=secret
rundeck.storage.provider.2.config.engineVersion=2
rundeck.storage.provider.2.config.storageBehaviour=vault
```

For AppRole authentication instead of a token, see `rundeck-infra/kubernetes/openshift-kustomize/base/vault/` and `lab/services/vault-setup-job.yaml`.

> Dev mode keeps everything in memory: secrets are recreated on every start. Never use dev mode or a fixed root token outside a lab.
