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

Calls the Rundeck API with a secure token inside a `set -x` script while the mask-passwords filter hides the token.

> **Note:** Shows that secure option values are masked even when the shell echoes the command line.

## `mask-passwords-secure-option.yaml`

Echoes a secure Key Storage option; the mask-passwords filter prints [SECURE] instead of the value.

## `run-as-user-inline-script.xml`

Runs an inline script on the Rundeck server as another OS user and prints the RD_* environment and effective user.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-command-step.xml`

Runs a command on the Rundeck server as another user, from a workflow step, while the job targets other nodes.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-command.xml`

Runs `env` and `whoami` on the Rundeck server through a sudo local node executor, so they run as another OS user.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `run-as-user-local-script-step.xml`

Runs a script on the Rundeck server as another user with the Sudo Local Script workflow step.

> **Note:** Part of the run-as-another-user example: the project uses the sudo local node executor and file copier, so local commands run as the user set in the node attributes. See `config-examples/projects/local-execution-as-user.properties`.

## `su-secondary-auth.yaml`

Logs in over SSH with a password and runs commands through `su - appuser`, answering the su prompt from a secure option.

> **Note:** The node must define sudo-command-enabled, sudo-command-pattern ^su$ and the password options.
