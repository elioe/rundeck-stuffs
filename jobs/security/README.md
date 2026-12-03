# Security

Secure options, Key Storage and masking secrets in the execution log.

| File | Rundeck job name | Source |
|---|---|---|
| [`mask-passwords-api-call.yaml`](mask-passwords-api-call.yaml) | Test_Mask_Password | Own lab |
| [`mask-passwords-secure-option.yaml`](mask-passwords-secure-option.yaml) | Test_MaskPasswords | Own lab |

## `mask-passwords-api-call.yaml`

Calls the Rundeck API with a token from a secure option inside a `set -x` script, and uses the global `mask-passwords` log filter to replace the token with `[SECURE]` in the output.

> **Note:** Shows that secure option values are masked even when the shell echoes the command line.

## `mask-passwords-secure-option.yaml`

Echoes a secure option read from Key Storage; the `mask-passwords` log filter prints `[SECURE]` instead of the value.
