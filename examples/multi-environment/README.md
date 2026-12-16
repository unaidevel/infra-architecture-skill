# Two independent environments

Which resources exist in development and production, and what changes between them?

[dev](dev/main.tf) and [prod](prod/main.tf) are separate roots. Each calls the same [observability module](modules/observability/main.tf). Ask for both roots explicitly when comparing them.

## Try it

With the [skill installed](../../docs/installation.md), open the repository root and use one of the following prompts. This is a static documentation exercise. No deployment, initialization or AWS credentials are needed.

```text
$infra-architecture-skill detailed examples/multi-environment including both dev and prod inline only
```

```text
/infra-architecture-skill detailed examples/multi-environment including both dev and prod inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Run again with only `examples/multi-environment/dev`. The alarm has zero instances and the production resources must disappear.
