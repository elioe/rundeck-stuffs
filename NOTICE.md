# Changes from the originals

The files under `jobs/` were copied from the source repositories at the commits listed in the README and modified as follows:

1. **File name**: renamed to kebab-case after what the job does. The job `<name>` inside the XML was **not** changed.
2. **Description**: the job's `<description>` field (or `description:` in YAML) was replaced with an English description.
3. **Sensitive data** was replaced with placeholders:
   - API tokens hardcoded in options and scripts → `CHANGE_ME_API_TOKEN`
   - Personal email address in the PagerDuty steps → `oncall@example.com`
   - Private IP of the MariaDB server → `db.example.local`
   - Project name tied to a support case → `my-project`
   - Customer-specific Key Storage path (`keys/<customer>/…`) → `keys/example/service_account`

   The default sample credentials (`admin/admin`, `user1/user`) were left as they are because they are part of what the job demonstrates.
4. **Duplicates skipped**: these files from rundeckplayground were not copied:

   - `rundeckplayground/Hello World-1b1f2d09-a976-45dc-9560-a7e0868d1394.xml`: duplicate of `basics/hello-world.xml` (same UUID)
   - `rundeckplayground/Hello World Clone.xml`: identical copy of `Hello World-…xml`
   - `rundeckplayground/Export example-486d0dd3-a8ba-4278-8062-34c818b0c301.xml`: duplicate of `basics/export-example.xml` (same UUID)
   - `rundeckplayground/Report External IP-f82c54ed-8a58-4e35-ab30-4e92d9169794.xml`: duplicate of `basics/report-external-ip.xml` (same UUID)
   - `rundeckplayground/Sample Kubernetes job-ccf9fab5-046d-4dad-a3d1-44df0f76fb8b.xml`: duplicate of `integrations/kubernetes-pi-job.xml` (same UUID)
   - `rundeckplayground/Test job-22da04a9-3825-4160-aa0b-966fd6430478.xml`: older 2-step version of `data-passing/capture-external-ip.xml`

Everything else (steps, options, plugins and UUIDs) is identical to the original.

## Jobs from the owner's labs (`Source: Own lab`)

These jobs were rebuilt from the databases of local Rundeck test instances and Vagrant/VirtualBox lab VMs (Rundeck 3.0–3.4: embedded H2 plus lab MySQL, PostgreSQL and Oracle servers) into YAML job definitions, plus one exported project archive (XML), then generalized before publishing:

- Project names, job groups and issue keys tied to customers, colleagues or support cases were replaced with neutral names (`Ansible`, `Jira`, `File_Transfer`, `OPS-1`, …).
- Credentials were removed: AWS access keys, database, SMB and SSH passwords and API tokens written in steps or option defaults were replaced with options backed by Key Storage (`keys/example/…`, `keys/aws/…`) or `CHANGE_ME_*` placeholders.
- Personal and internal values (email addresses, Atlassian site, private IPs, hostnames, local paths, SSH key file names) were replaced with `example.com`, `192.0.2.x` (documentation range), `tags: linux` node filters and generic paths.
- Two job references in the incident-response set pointed at a group that did not exist (`Tomcat`, `Platform_Repair_Tomcat`); they were fixed to `Platform_Repair/Tomcat`.
- Trivial jobs (single `ls`/`env`/`echo` steps) and duplicates were not published.

## Job documentation (all categories)

Every job definition outside `jobs/content-library/`, including third-party ones, now has a full Markdown description generated with Claude using the v2 documentation prompt (`jobs/content-library/genai/prompts/job-documentation-v2.md`): a one-line summary (shown in the Rundeck job list), a "Claude Documented" badge, an information table, author (upstream author for third-party jobs), prerequisites, options, external endpoints, steps, technical details and a disclaimer. Only the `description` field changed; steps, options and UUIDs are untouched. `scheduling/nightly-backup.yaml` also got a YAML fix (`filterExclude` value quoted; the file did not parse before).

## Content library (`jobs/content-library/`)

Jobs from a Runbook Automation content library that the owner built with former colleagues, published in their original JSON format and group layout with these changes:

- The `user` field (job owner) and author lines in descriptions were removed.
- Organization-specific values were replaced: Atlassian site → `your-domain.atlassian.net`, PagerDuty subdomain → `your-subdomain.pagerduty.com`, Confluence space and folder IDs → `CHANGE_ME_SPACE_ID` / `CHANGE_ME_FOLDER_ID`, email addresses → `*@example.com`, a Slack workflow-trigger URL → `https://hooks.slack.com/triggers/CHANGE_ME`, and Key Storage paths that contained user names → `keys/project/content-library/pd-token` and `keys/rba/rba-token`.
- `functions/get-random-string` was not published: it is the same job as `functions/generate-random-string`, with the same UUID.
- `runbook-automation/data/rba-data-option-local`, `rba-data-option-packages-local` and `use-case/email-oncalls-report-csv` shared a UUID with a sibling variant; they got new UUIDs so both variants can live in one project.
- A trailing space was removed from the name of `runner/management/eks/delete-eks-runner-deployment`.

Steps, scripts, options and the AI-generated descriptions are otherwise unchanged.

## rundeck-infra/ and scripts/

Copied from [g3nsvrv/Rundeck-Scripts](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f) (`Docker/`, `Kubernetes/`, `Scripts/`) with these changes:

1. **Layout**: reorganized into `rundeck-infra/docker`, `rundeck-infra/kubernetes` and `scripts/<topic>`. Folders were renamed (for example `rundeck-single-docker` → `rundeck-single`, `api_token` → `token-auth`), and extension-less scripts in `Scripts/jobs/` got a `.sh` extension and, where the old name was misleading, a new name (listed in each README).
2. **`.env` → `.env.example`** in every Docker environment; `.env` is git-ignored.
3. **Not included**:
   - `Docker/rundeck-oracle-18c/rundeck/lib/ojdbc8.jar`: Oracle's JDBC driver, under Oracle's license. Download instructions are in `rundeck-infra/docker/rundeck-oracle/README.md`.
   - `Docker/rundeck-oracle-18c/oracle/`: an older copy of the Oracle Dockerfiles; the newer `18.4.0/` copy (the one `.env` used) is kept as `oracle/`.
   - `Scripts/rundeck/bulk/import_projects/JobXXXX.*` were previously under `jobs/templates/`; they now sit next to the script that uses them.
4. **Sensitive data replaced with placeholders**:
   - Enterprise Runner ID and token in `kubernetes/runner/runner.yaml` and `create-runner.sh` → `CHANGE_ME_RUNNER_ID` / `CHANGE_ME_RUNNER_TOKEN`
   - API tokens in `print-forecast.sh` and `execute-first-sunday-except-day-1.sh` → `CHANGE_ME_API_TOKEN`
   - Internal Rundeck URL, public IPs and Azure database host in the Kubernetes manifests → `rundeck.example.com` / `my-mysql-server.mysql.database.azure.com`
   - Ticket- and customer-derived names (namespaces, resource groups, labels, vCenter folder and VM prefix, project name) → `rundeck`, `my-resource-group`, `lab`, `rundeck-vms`, `rundeck-vm-`, `my-project`
   - Private vCenter IP → `vcenter.example.local`
   - `kubernetes/aks-notes.md` was rewritten from `Kubernetes/kubernetes-install.txt` with variables instead of the original registry, resource group and cluster names, and the retired Helm `stable` repo replaced by `ingress-nginx`.
5. **Own scripts**: `scripts/bulk/load-test/` and `scripts/server-ops/add-realm-users.sh` are the owner's scripts, rewritten to read the server URL and token from the environment instead of hardcoding them (the originals had API tokens and server hostnames in the code). The owner's own scripts also include `scripts/rundeck-api/token-auth/{get-job-definition,export-projects-zip,scm-import-all,bulk-update-node-filter}.sh`, `scripts/rundeck-cli/`, `scripts/nodes/` and the legacy `scripts/solaris/` (organization names, people, emails, tokens and hostnames removed; Solaris comments translated to English). `config-examples/` holds the owner's node definitions, ACL, email templates and playbook, with IPs, users and Key Storage paths generalized.
6. **Bug fix**: `scripts/bulk/import-projects/importProjects.sh` imported jobs into a project with a hardcoded user prefix; it now uses `$projectName`.

Lab default passwords (`rundeckpassword`, `Pa$$w0rd!`, `admin/admin`, …) were left as they are.

## Original content

`rundeck-infra/docker/rundeck-ssl`, `rundeck-infra/docker/bastion-ha`, `rundeck-infra/docker/vault-dev` and `rundeck-infra/kubernetes/openshift-kustomize` are the repository owner's own labs. `bastion-ha` builds on the demo environment of [rundeck-plugins/openssh-bastion-node-execution](https://github.com/rundeck-plugins/openssh-bastion-node-execution) (HAProxy and the second bastion were added); the plugin itself is downloaded from its release at build time, and `yaml-text-source.zip` is an Apache 2.0 Rundeck plugin. License keys, SSH keys and TLS keys are never committed: each environment has a script or instructions to generate or provide them.
