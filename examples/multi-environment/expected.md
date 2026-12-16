<!-- infra-architecture:start -->
# Orders logs · development and production

The two roots instantiate the same module independently. Across both roots there are **five managed instances** and one disabled alarm declaration in development. Always qualify each address with its root.

```mermaid
flowchart TB
  subgraph g_dev["dev · eu-west-1"]
    n_dev_logs[("API logs · 7 days")]:::data
    n_dev_filter["ERROR filter"]:::compute
    n_dev_metric("Orders/dev · ErrorCount"):::network
    n_dev_logs -->|matching records| n_dev_filter
    n_dev_filter -->|emits| n_dev_metric
  end
  subgraph g_prod["prod · eu-central-1"]
    n_prod_logs[("API logs · 90 days")]:::data
    n_prod_filter["ERROR filter"]:::compute
    n_prod_metric("Orders/prod · ErrorCount"):::network
    n_prod_alarm["Alarm · five errors in five minutes"]:::compute
    n_prod_logs -->|matching records| n_prod_filter
    n_prod_filter -->|emits| n_prod_metric
    n_prod_metric -->|evaluated by| n_prod_alarm
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
```

Arrows show configured log processing and metric evaluation. The rounded metric nodes represent outputs of filters, not additional managed resources. The alarm watches a matching namespace and metric name. It has no declared notification destination.

| Address inside the root | [dev](dev/main.tf#L1-L11) | [prod](prod/main.tf#L1-L11) | Definition |
|---|---|---|---|
| `module.logs.aws_cloudwatch_log_group.api` | 1 | 1 | [Regional log group](modules/observability/main.tf#L13-L16) |
| `module.logs.aws_cloudwatch_log_metric_filter.errors` | 1 | 1 | [Filter and metric namespace](modules/observability/main.tf#L18-L28) |
| `module.logs.aws_cloudwatch_metric_alarm.errors[0]` | 0 | 1 | [Conditional count and threshold](modules/observability/main.tf#L30-L42) |

Both roots expose the [same module output](modules/observability/main.tf#L44-L46). Selecting `dev` alone gives two instances. Selecting `prod` gives three. There is no cross-environment dependency, account mapping or evidence of remote state isolation.
<!-- infra-architecture:end -->
