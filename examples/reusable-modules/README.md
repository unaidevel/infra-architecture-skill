# Reusable queue and monitoring modules

Which alarm watches each queue, and how is the queue name passed between modules?

[main.tf](main.tf) creates two keyed calls each to the [queue](modules/queue/main.tf) and [monitor](modules/monitor/main.tf) modules. The intermediate local maps each key to its own output.

## Try it

With the [skill installed](../../docs/installation.md), open the repository root and use one of the following prompts. This is a static documentation exercise. No deployment, initialization or AWS credentials are needed.

```text
$infra-architecture-skill modules examples/reusable-modules inline only
```

```text
/infra-architecture-skill modules examples/reusable-modules inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Remove the `import` key in a scratch copy. Only the export queue and its own monitor should remain, with the same instance addresses.
