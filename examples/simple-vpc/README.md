# Shared VPC

How many subnets will the map create, and is a public website visible?

[main.tf](main.tf) declares a tag lookup, a keyed pair of subnets, a security group and one ingress rule. The VPC must already exist for the lookup to return a result.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill network examples/simple-vpc inline only
```

```text
/infra-architecture-skill network examples/simple-vpc inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Remove the `app_b` map entry in a scratch copy. The count should fall from four managed instances to three without renaming `app_a`.
