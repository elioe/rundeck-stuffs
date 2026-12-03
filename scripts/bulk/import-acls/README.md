# Bulk: ACL import

Load-testing helper for ACLs.

| File | Description |
|---|---|
| [`import-acl.sh`](import-acl.sh) | Creates 100 system ACL policies, `rundeckRole0001` … `rundeckRole0100`, from `template.aclpolicy`. Each one grants read access to all projects for the group of the same name.<br>**Note:** Pairs with `scripts/active-directory/BulkCreateUsersAndGroups.ps1`, which creates matching AD groups. |
| [`template.aclpolicy`](template.aclpolicy) | ACL template; `XXXX` is replaced by the number. |
