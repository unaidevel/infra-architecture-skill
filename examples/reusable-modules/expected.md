<!-- infra-architecture:start -->
# Jobs · key-preserving module composition

One root calls two local module definitions with the same two keys. This produces **four module instances and four managed resources**. Do not count the reusable definitions again.

```mermaid
flowchart LR
  n_root["Root · workloads"]:::compute
  subgraph g_export["Key · export"]
    n_export_queue[("jobs-export · 1 day")]:::data
    n_export_alarm["Backlog alarm · above 50"]:::compute
    n_export_queue -->|name via local.queue_names| n_export_alarm
  end
  subgraph g_import["Key · import"]
    n_import_queue[("jobs-import · 4 days")]:::data
    n_import_alarm["Backlog alarm · above 100"]:::compute
    n_import_queue -->|name via local.queue_names| n_import_alarm
  end
  n_root -->|jobs export| n_export_queue
  n_root -->|jobs import| n_import_queue
  n_root -->|backlog export| n_export_alarm
  n_root -->|backlog import| n_import_alarm
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
```

Arrows from the root show module calls. Horizontal arrows represent a queue name supplied to a monitor. They do not describe a message consumer.

| Qualified address | Input or output |
|---|---|
| `module.jobs["export"].aws_sqs_queue.jobs` | `jobs-export`, 86,400 seconds |
| `module.jobs["import"].aws_sqs_queue.jobs` | `jobs-import`, 345,600 seconds |
| `module.backlog["export"].aws_cloudwatch_metric_alarm.backlog` | `QueueName = jobs-export`, threshold 50 |
| `module.backlog["import"].aws_cloudwatch_metric_alarm.backlog` | `QueueName = jobs-import`, threshold 100 |

## Binding trace

1. The [root map](main.tf#L5-L10) defines both keys independently of provider-generated IDs.
2. Each [queue call](main.tf#L12-L18) creates a [queue and its name output](modules/queue/main.tf#L9-L17).
3. The [intermediate map and monitor calls](main.tf#L20-L30) index each output with the same key. The [alarm dimension](modules/monitor/main.tf#L9-L20) selects that queue's visible backlog.
4. The [root ARN map](main.tf#L32-L34) preserves the keys. The [individual ARN values](modules/queue/main.tf#L19-L21) remain unresolved until supplied by the provider.

Removing `import` removes its two declared instances from the static inventory. The export addresses stay stable. Nothing here establishes a deployed account, running consumers or alarm notification targets.
<!-- infra-architecture:end -->
