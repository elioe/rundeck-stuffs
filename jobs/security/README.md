# Security

Secure options, Key Storage and masking secrets in the execution log.

| File | Rundeck job name | Source |
|---|---|---|
| [`mask-passwords-api-call.yaml`](mask-passwords-api-call.yaml) | Test_Mask_Password | Own lab |
| [`mask-passwords-secure-option.yaml`](mask-passwords-secure-option.yaml) | Test_MaskPasswords | Own lab |
| [`run-as-user-inline-script.xml`](run-as-user-inline-script.xml) | Local-InlineScript | Own lab |
| [`run-as-user-local-command-step.xml`](run-as-user-local-command-step.xml) | Local-Command-WorkflowStep | Own lab |
| [`run-as-user-local-command.xml`](run-as-user-local-command.xml) | Local-Command | Own lab |
| [`run-as-user-local-script-step.xml`](run-as-user-local-script-step.xml) | Local-Script-WorkflowStep | Own lab |
| [`su-secondary-auth.yaml`](su-secondary-auth.yaml) | Secondary authentication with su | Own lab |

## `mask-passwords-api-call.yaml`

Calls the Rundeck API with a token from a secure option inside a `set -x` script, and uses the global `mask-passwords` log filter to replace the token with `[SECURE]` in the output.

> **Note:** Shows that secure option values are masked even when the shell echoes the command line.

## `mask-passwords-secure-option.yaml`

Echoes a secure option read from Key Storage; the `mask-passwords` log filter prints `[SECURE]` instead of the value.

## `run-as-user-inline-script.xml`

Runs an inline script on the Rundeck server node as another OS user and prints the RD_* environment, the option value and the effective user.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-command-step.xml`

Runs a local command as another user in the middle of a workflow dispatched to other nodes, with the Sudo Local Command workflow step.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-command.xml`

Runs commands on the Rundeck server node (env, whoami) through the project's sudo local node executor, so they run as another OS user.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-script-step.xml`

Runs a local script as another user with the Sudo Local Script workflow step.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `su-secondary-auth.yaml`

Logs in over SSH with a password, then runs commands through `su - <user>`; Rundeck answers the su password prompt with a second secure option, as configured in the node (see config-examples/nodes/sudo-su-with-password-options.xml).

> **Note:** The node must define sudo-command-enabled, sudo-command-pattern ^su$ and the password options.
