<!-- infra-architecture:start -->
# Invoice processing · event delivery and access

The [configuration](main.tf#L1-L93) declares **nine managed resources** in `eu-west-1`. The publisher, image contents and eventual destination of processed invoices are outside this repository.

## Filtered delivery and failure path

```mermaid
flowchart LR
  n_billing("SNS · billing-events"):::network
  n_invoices[("SQS · invoices")]:::data
  n_failed[("SQS · invoice-failures")]:::data
  n_worker["Lambda · invoice-worker"]:::compute
  n_billing -->|event = invoice.created| n_invoices
  n_invoices -->|polled batches up to 5| n_worker
  n_invoices -.->|redrive after receive limit| n_failed
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
```

Solid arrows follow messages. The dotted path depends on unsuccessful processing and the queue's receive threshold. The [subscription](main.tf#L44-L53) selects the `event` message attribute. The [event source mapping](main.tf#L87-L93) polls only the invoices queue. The [redrive policy](main.tf#L16-L24) sets `maxReceiveCount` to 5. The failure queue has no declared consumer.

## Authorization

```mermaid
flowchart LR
  n_sns(["SNS principal"]):::external
  n_lambda(["Lambda principal"]):::external
  n_role{{"Invoice worker role"}}:::security
  n_invoices[("SQS · invoices")]:::data
  n_sns -->|SendMessage from billing topic| n_invoices
  n_lambda -->|assume role| n_role
  n_role -->|receive, delete, read attributes| n_invoices
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
  classDef security fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

These arrows indicate permissions. The [queue policy](main.tf#L30-L42) restricts the source ARN. The [trust and execution policies](main.tf#L55-L77) permit Lambda to assume the worker role and interact with the source queue. This explains why the permission and message-flow arrows point in different directions.

| Group | Count | Evidence |
|---|---:|---|
| Queues | 2 | [Source and failure queues](main.tf#L10-L24) |
| Topic, queue policy and subscription | 3 | [Filtered delivery](main.tf#L26-L53) |
| Role and inline policy | 2 | [Worker access](main.tf#L55-L77) |
| Function and event mapping | 2 | [Image input, timeout and batch size](main.tf#L79-L93) |

Removing the event mapping leaves the worker's permissions intact but removes the evidenced delivery path to Lambda.
<!-- infra-architecture:end -->
