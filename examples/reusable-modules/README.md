# Reusable queue and monitoring modules

Which alarm watches each queue, and how is the queue name passed between modules?

[main.tf](main.tf) creates two keyed calls each to the [queue](modules/queue/main.tf) and [monitor](modules/monitor/main.tf) modules. The intermediate local maps each key to its own output.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill modules examples/reusable-modules inline only
```

```text
/infra-architecture-skill modules examples/reusable-modules inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Remove the `import` key in a scratch copy. Only the export queue and its own monitor should remain, with the same instance addresses.
