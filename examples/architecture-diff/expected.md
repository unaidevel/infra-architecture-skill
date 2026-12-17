<!-- infra-architecture:start -->
# Shop · architecture changes

**Before** — [Original Terraform root](before/main.tf) in `eu-west-1`

**After** — [Revised Terraform root](after/main.tf) in `eu-west-1`

The internal ALB still listens on HTTP port 80. Its default action now forwards to the orders target group on port 8080. The comparison covers managed instances and two request-path connections per snapshot, the listener binding and its default forwarding action. Subnet and VPC inputs remain unresolved.

| Compared items | Before | Added | Modified | Removed | Unchanged | After |
|---|---:|---:|---:|---:|---:|---:|
| Managed instances | 3 | 1 | 1 | 1 | 1 | 3 |
| Connections | 2 | 1 | 0 | 1 | 1 | 2 |

## Diagram

```mermaid
flowchart LR
  n_shop("Unchanged · internal ALB"):::unchanged
  n_http("Modified · HTTP listener 80"):::modified
  n_legacy("Removed · shop-legacy · HTTP 80"):::removed
  n_orders("Added · shop-orders · HTTP 8080"):::added
  n_shop -->|listener| n_http
  n_http -->|Removed · before only| n_legacy
  n_http -->|Added · after only| n_orders
  classDef added fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef modified fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef removed fill:#FEE2E2,stroke:#B91C1C,color:#0F172A
  classDef unchanged fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows follow configured requests. Green marks additions, red marks removals, amber marks modifications and gray provides unchanged context. Each snapshot has exactly one default forwarding destination.

## Change evidence

| Item | Change | Before and source | After and source |
|---|---|---|---|
| `aws_lb.shop` | Unchanged | [Internal ALB](before/main.tf#L13-L18) | [Same settings](after/main.tf#L13-L18) |
| `aws_lb_listener.http` | Modified | [HTTP 80 on shop, forwards to legacy](before/main.tf#L27-L36) | [Same listener, forwards to orders](after/main.tf#L27-L36) |
| `aws_lb_target_group.legacy` | Removed | [HTTP port 80](before/main.tf#L20-L25) | Absent |
| `aws_lb_target_group.orders` | Added | Absent | [HTTP port 8080](after/main.tf#L20-L25) |
| Listener → legacy | Removed | [Old default action](before/main.tf#L32-L35) | Absent |
| Listener → orders | Added | Absent | [New default action](after/main.tf#L32-L35) |

## Implications and uncertainties

Check whether the intended backends accept HTTP on 8080. Neither snapshot declares target registrations or the effective security rules. The two group addresses have no explicit move mapping. Deployment actions, backend health and actual traffic remain unknown.
<!-- infra-architecture:end -->
