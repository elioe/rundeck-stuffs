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
