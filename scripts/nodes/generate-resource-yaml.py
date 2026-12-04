#!/usr/bin/env python3
"""Generate a large Rundeck resource model (YAML) for lab and load tests.

Writes <project>.yaml with <count> nodes per environment, named
target_<env>_<n>, tagged env:<env>. Hostnames are placeholders, so the
nodes are only useful for UI, filter and ACL tests, not for execution.

When run as a Rundeck script step, the project name can come from
@job.project@; otherwise pass it as an argument.

usage: generate-resource-yaml.py <project> [count] [--os Windows|Unix] [--user USER]
"""
import argparse

ENVIRONMENTS = ["dev", "sit", "uat", "qat", "prod", "train", "dr",
                "env1", "env3", "stag", "preProd", "sandbox", "test2", "prod2"]

p = argparse.ArgumentParser()
p.add_argument("project")
p.add_argument("count", nargs="?", type=int, default=60)
p.add_argument("--os", default="Windows")
p.add_argument("--user", default="rundeck")
a = p.parse_args()

with open(a.project + ".yaml", "w") as f:
    for n in range(a.count):
        for env in ENVIRONMENTS:
            f.write(f"target_{env}_{n}:\n"
                    f"  nodename: target_{env}_{n}\n"
                    f"  hostname: target-{env.lower()}-{n}.example.com\n"
                    f"  osFamily: {a.os}\n"
                    f"  username: {a.user}\n"
                    f"  tags: 'env:{env}'\n")
print(f"{a.count * len(ENVIRONMENTS)} nodes written to {a.project}.yaml")
