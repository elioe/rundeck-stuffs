# Active Directory

Scripts to prepare an AD domain for Rundeck LDAP/AD tests.

| File | Description |
|---|---|
| [`BulkCreateUsersAndGroups.ps1`](BulkCreateUsersAndGroups.ps1) | Creates the OUs `Rundeck/Users` and `Rundeck/Roles`, 100 users `rundeckUser0001…0100`, 100 groups `rundeckRole0001…0100`, and adds every user to every group (10,000 memberships), for LDAP sync performance tests.<br>**Note:** Uses the domain `rundeck.local` and one shared password; adjust the variables at the top. |
