# Two independent environments

Which resources exist in development and production, and what changes between them?

[dev](dev/main.tf) and [prod](prod/main.tf) are separate roots. Each calls the same [observability module](modules/observability/main.tf). Ask for both roots explicitly when comparing them.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill detailed examples/multi-environment including both dev and prod inline only
```

```text
/infra-architecture-skill detailed examples/multi-environment including both dev and prod inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Run again with only `examples/multi-environment/dev`. The alarm has zero instances and the production resources must disappear.
