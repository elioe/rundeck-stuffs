# config-examples

Small, reusable configuration snippets for Rundeck.

| File | What it shows |
|---|---|
| [`nodes/sudo-su-with-password-options.xml`](nodes/sudo-su-with-password-options.xml) | Node that uses SSH password authentication and `su` as "sudo", with both passwords taken from secure job options (`ssh-password-option`, `sudo-password-option`) and custom `sudo-command-pattern` / `sudo-prompt-pattern`. |
| [`nodes/password-from-key-storage.yaml`](nodes/password-from-key-storage.yaml) | Node (YAML resource format) whose SSH and sudo passwords come from Key Storage paths. |
| [`nodes/password-from-key-storage.xml`](nodes/password-from-key-storage.xml) | The same idea in the XML resource format. |
| [`acl/project-user.aclpolicy`](acl/project-user.aclpolicy) | Least-privilege policy for the `user` group: read/configure one project, run one job (with `runAs`), run ad-hoc commands and target one node. |
| [`email-templates/job-output.html`](email-templates/job-output.html) | HTML email notification template that embeds the job output (`${logoutput.data}`). |
| [`email-templates/execution-summary.html`](email-templates/execution-summary.html) | HTML email template with job name, start and end dates and result. |
| [`projects/local-execution-as-user.properties`](projects/local-execution-as-user.properties) | Project configuration that makes the sudo local node executor and file copier the defaults, so local commands run as another OS user (`runnertest`) with the sudo password from Key Storage. Used by `jobs/security/run-as-user-*.xml`. |
| [`ansible/play-test.yaml`](ansible/play-test.yaml) | Minimal playbook (`ping` on the `centos` group) used by `jobs/integrations/ansible-playbook-file.yaml`. |

Email templates are set per notification (*Email → Template*) or globally with `rundeck.mail.template.file` in `rundeck-config.properties`. Node files can be used as a File resource model source in a project.
