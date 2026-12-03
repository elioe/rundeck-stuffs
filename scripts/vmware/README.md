# VMware vCenter

Scripts for vCenter labs.

| File | Description |
|---|---|
| [`vcenter-api-test.sh`](vcenter-api-test.sh) | Opens a vCenter REST session, writes the VM list to `vm-list.log` and each VM's details to `vm-state.log`, then closes the session.<br>**Note:** Prompts for host, user and password; uses `curl -k` (no TLS verification). |
| [`BulkCreateVMsvCenter.ps1`](BulkCreateVMsvCenter.ps1) | PowerCLI script that clones N VMs from a template VM, spreading them across random connected hosts of a cluster, with a customization spec.<br>**Note:** Based on a script by Magnus Andersson (credited in the file). vCenter credentials are set at the top. |
