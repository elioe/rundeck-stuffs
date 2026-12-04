# File transfer

Moving files between nodes, SMB shares, FTP servers and S3, with existence and integrity checks.

| File | Rundeck job name | Source |
|---|---|---|
| [`check-remote-file-exists.yaml`](check-remote-file-exists.yaml) | Check remote file exists | Own lab |
| [`copy-files-by-pattern.yaml`](copy-files-by-pattern.yaml) | Copy files by pattern | Own lab |
| [`copy-files-plugin.yaml`](copy-files-plugin.yaml) | Copy files to nodes | Own lab |
| [`file-transfer-plugin-ftp.yaml`](file-transfer-plugin-ftp.yaml) | FTP file transfer | Own lab |
| [`file-transfer-plugin-http.yaml`](file-transfer-plugin-http.yaml) | HTTP file transfer | Own lab |
| [`s3-copy-file.yaml`](s3-copy-file.yaml) | S3 copy file | Own lab |
| [`s3-move-file.yaml`](s3-move-file.yaml) | S3 move file | Own lab |
| [`smb-get-file.yaml`](smb-get-file.yaml) | SMB get file | Own lab |
| [`smb-transfer-with-md5-check.yaml`](smb-transfer-with-md5-check.yaml) | SMB transfer with MD5 check | Own lab |

## `check-remote-file-exists.yaml`

Checks over SSH whether a file exists on a remote host and exports the result for later steps.

> **Note:** Uses password SSH through `sshpass`; prefer key-based SSH outside a lab.

## `copy-files-by-pattern.yaml`

Copies the files that match a pattern from a source folder to a destination folder on the Linux nodes.

## `copy-files-plugin.yaml`

Copies `/var/rundeck/files/*` from the Rundeck server to `/tmp/copied_files/` on the Linux nodes with the Copy File step.

## `file-transfer-plugin-ftp.yaml`

Transfers a file between two FTP servers with the Enterprise File Transfer step and Key Storage passwords.

> **Note:** Requires the Rundeck Enterprise File Transfer plugin.

## `file-transfer-plugin-http.yaml`

Downloads a file over HTTP to a local folder on the node with the Enterprise File Transfer step.

> **Note:** Requires the Rundeck Enterprise File Transfer plugin.

## `s3-copy-file.yaml`

Copies `/tmp/report.html` from the node to two S3 buckets with the AWS CLI S3 cp step.

> **Note:** Requires the AWS S3 steps plugin and the AWS CLI. Access key IDs are placeholders; secret keys are read from Key Storage.

## `s3-move-file.yaml`

Moves a local file from the node to an S3 bucket with the AWS CLI S3 mv step.

> **Note:** Requires the AWS S3 steps plugin and the AWS CLI on the node. The access key ID is a placeholder; the secret key is read from Key Storage.

## `smb-get-file.yaml`

Downloads a file from an SMB share to each node with smbclient, using a Key Storage password.

> **Note:** Requires `smbclient` on the nodes.

## `smb-transfer-with-md5-check.yaml`

Checks a file, verifies its MD5, downloads it from SMB to the Rundeck server and verifies the copy, with ruleset branches.

> **Note:** Requires `smbclient` on the Rundeck server and the ruleset strategy (Enterprise). SMB credentials come from options; the password is read from Key Storage.
