<!-- infra-architecture:start -->
# Orders · architecture

The [root](main.tf#L1-L85) and [API module](api/main.tf#L1-L49) describe an internal Application Load Balancer, a Lambda handler and a PostgreSQL database in `eu-west-1`. There are **nine managed instances and one lookup**. The root manages seven instances and `module.api` manages two.

## Configured request path

```mermaid
flowchart LR
  subgraph g_orders_eu_west_1["AWS · eu-west-1"]
    n_orders_lb("Internal ALB"):::network
    n_orders_listener("HTTP · 80"):::network
    n_orders_tg("Target group · orders-handler"):::network
    n_orders_api_lambda["Lambda · orders"]:::compute
    n_orders_lb -->|listener| n_orders_listener
    n_orders_listener -->|forward| n_orders_tg
    n_orders_tg -->|Lambda target| n_orders_api_lambda
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
```

Arrows follow configured forwarding. The [listener](main.tf#L34-L43) targets the [Lambda group](main.tf#L29-L32). The [attachment](main.tf#L72-L77) consumes the function ARN through the [module output](api/main.tf#L47-L49). The explicit `depends_on` on the module supplies ordering, not another request hop.

## Access and placement

```mermaid
flowchart TB
  n_orders_alb_principal(["Elastic Load Balancing principal"]):::external
  n_orders_runtime(["Role lookup · orders-runtime"]):::external
  n_orders_api_lambda["Lambda · orders"]:::compute
  n_orders_db[("RDS · PostgreSQL")]:::data
  n_orders_api_sg{{"Function security group input"}}:::security
  n_orders_db_sg{{"Database security group input"}}:::security
  n_orders_alb_principal -->|InvokeFunction scoped to target group| n_orders_api_lambda
  n_orders_api_lambda -->|execution role| n_orders_runtime
  n_orders_api_lambda -->|associated with| n_orders_api_sg
  n_orders_api_sg -->|permitted TCP 5432| n_orders_db_sg
  n_orders_db -->|associated with| n_orders_db_sg
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
  classDef security fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows describe grants and associations. Gray nodes are external identities. Amber nodes are input references to security groups. Neither group is created by this root. The [invocation grant](api/main.tf#L39-L45) is scoped by the [target group input](main.tf#L69). The [PostgreSQL rule](main.tf#L79-L85) admits the function group as a source.

## Resource inventory

| Address | Evidence and role |
|---|---|
| `aws_lb.internal` | [Internal endpoint and subnet inputs](main.tf#L21-L27) |
| `aws_lb_target_group.orders` | [Lambda target type](main.tf#L29-L32) |
| `aws_lb_listener.http` | [HTTP forwarding](main.tf#L34-L43) |
| `aws_db_subnet_group.orders` | [Database placement choices](main.tf#L45-L47) |
| `aws_db_instance.orders` | [Encrypted PostgreSQL with public access disabled](main.tf#L49-L61) |
| `aws_lb_target_group_attachment.api` | [Target registration](main.tf#L72-L77) |
| `aws_vpc_security_group_ingress_rule.postgres` | [Database ingress](main.tf#L79-L85) |
| `module.api.aws_lambda_function.orders` | [Workload and configuration](api/main.tf#L21-L37) |
| `module.api.aws_lambda_permission.alb` | [Invocation permission](api/main.tf#L39-L45) |
| `module.api.data.aws_iam_role.runtime` | [Existing role lookup](api/main.tf#L17-L19) |

## What remains unknown

The [database host binding](main.tf#L63-L70) reaches [`DB_HOST`](api/main.tf#L34-L36). The code supplies an endpoint and an ingress rule. The handler implementation is outside the project, so database queries and successful connections remain unverified. Subnet IDs, availability zones, effective group policies and role permissions are also unresolved. The deployment package reference identifies a build artifact, not a runtime storage integration.
<!-- infra-architecture:end -->
