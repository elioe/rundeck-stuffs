# Long-running dummy container

An Alpine container that prints "The Process Has Been Started!", then writes a 10,000-character random string every minute for 90 minutes before exiting.

Use it as a predictable long-running workload, for example to test job timeouts, log streaming or container plugins.

Source: [sleep-test](https://github.com/g3nsvrv/Rundeck-Scripts/tree/1cd8ffd0c83295f91b172654476f7a76ee62501f/Docker)
