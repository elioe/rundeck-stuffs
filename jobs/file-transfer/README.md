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

Checks over SSH (`sshpass`) whether a file exists on a remote host, captures the result with a key-value log filter and exports it; the error handler reports a missing file.

> **Note:** Uses password SSH through `sshpass`; prefer key-based SSH outside a lab.

## `copy-files-by-pattern.yaml`

Copies the files that match a pattern (`file_*.txt` by default) from a source folder to a destination folder on the node.

## `copy-files-plugin.yaml`

Copies a folder from the Rundeck server to the nodes recursively with the built-in `copyfile` node step.

## `file-transfer-plugin-ftp.yaml`

Transfers a file between two FTP endpoints with the Enterprise File Transfer step, using passwords from Key Storage for source and destination.

> **Note:** Requires the Rundeck Enterprise File Transfer plugin.

## `file-transfer-plugin-http.yaml`

Downloads a file from an HTTP server to a local folder on the node with the Enterprise File Transfer step (source authenticated with a private key, destination with a password, both from Key Storage).

> **Note:** Requires the Rundeck Enterprise File Transfer plugin.

## `s3-copy-file.yaml`

Copies a local file from the node to two S3 buckets with the AWS CLI S3 `cp` node step.

> **Note:** Requires the AWS S3 steps plugin and the AWS CLI. Access key IDs are placeholders; secret keys are read from Key Storage.

## `s3-move-file.yaml`

Moves a local file from the node to an S3 bucket with the AWS CLI S3 `mv` node step.

> **Note:** Requires the AWS S3 steps plugin and the AWS CLI on the node. The access key ID is a placeholder; the secret key is read from Key Storage.

## `smb-get-file.yaml`

Downloads a file from an SMB share to each node with `smbclient`.

> **Note:** Requires `smbclient` on the nodes.

## `smb-transfer-with-md5-check.yaml`

Ruleset workflow that checks a file exists on the node, records its MD5, verifies it, downloads it from an SMB share to the Rundeck server, and verifies the copy's MD5. Each stage only runs if the previous checks passed (`export.exists`, `export.checked`), with separate messages for a missing file or a failed integrity check.

> **Note:** Requires `smbclient` on the Rundeck server and the ruleset strategy (Enterprise). SMB credentials come from options; the password is read from Key Storage.
