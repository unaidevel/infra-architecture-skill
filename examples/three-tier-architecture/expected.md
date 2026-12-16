<!-- infra-architecture:start -->
# Storefront · three tiers in two zones

The shop declares **28 managed instances** in `eu-west-1`. The public entry point forwards HTTPS requests to two EC2 targets. Network policy allows application instances to reach PostgreSQL. There is no application source to establish actual database traffic.

## Request path

```mermaid
flowchart LR
  n_web(["IPv4 client"]):::external
  n_alb("Internet-facing ALB"):::network
  n_pool("Target group · /health"):::network
  n_a["EC2 · app a"]:::compute
  n_b["EC2 · app b"]:::compute
  n_web -->|HTTPS 443| n_alb
  n_alb -->|forward HTTP 8080| n_pool
  n_pool -->|registered target| n_a
  n_pool -->|registered target| n_b
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows follow configured forwarding. The [listener and default action](main.tf#L30-L40) select the [HTTP target group](main.tf#L20-L28). The [attachments](main.tf#L60-L65) reuse the instance keys. Target health, certificate validity and the contents of the AMI remain unverified.

## Network and placement

```mermaid
flowchart TB
  subgraph g_shop["VPC · 10.40.0.0/16"]
    subgraph g_a["eu-west-1a"]
      n_ea("Edge · 10.40.1.0/24"):::network
      n_aa("App · 10.40.11.0/24"):::network
      n_da("DB · 10.40.21.0/24"):::network
    end
    subgraph g_b["eu-west-1b"]
      n_eb("Edge · 10.40.2.0/24"):::network
      n_ab("App · 10.40.12.0/24"):::network
      n_db("DB · 10.40.22.0/24"):::network
    end
    n_rt("Edge route table"):::network
    n_igw("Internet gateway"):::network
    n_alb("Internet-facing ALB"):::network
    n_a["EC2 · app a"]:::compute
    n_b["EC2 · app b"]:::compute
    n_pg[("PostgreSQL · Multi-AZ")]:::data
    n_alb -->|subnet| n_ea
    n_alb -->|subnet| n_eb
    n_ea -->|associated| n_rt
    n_eb -->|associated| n_rt
    n_rt -->|0.0.0.0/0| n_igw
    n_a -->|subnet| n_aa
    n_b -->|subnet| n_ab
    n_pg -->|DB subnet group| n_da
    n_pg -->|DB subnet group| n_db
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
```

Placement arrows point from a resource to a declared subnet. Route arrows point to a table and its next hop. The [two edge associations](network.tf#L38-L56) select the explicit IPv4 default route. The app and DB subnet declarations contain no explicit route to an Internet gateway or NAT. The DB group lists candidate subnets. It does not identify a live primary.

## Access boundaries

```mermaid
flowchart LR
  n_any(["0.0.0.0/0"]):::external
  n_front{{"Edge group"}}:::security
  n_app{{"Application group"}}:::security
  n_data{{"Database group"}}:::security
  n_any -->|TCP 443| n_front
  n_front -->|TCP 8080| n_app
  n_app -->|TCP 5432| n_data
  classDef security fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows represent allowed sources and ports. Each internal hop has a [paired outbound and inbound rule](security.tf#L16-L41). The [database endpoint output](main.tf#L85-L87) alone does not demonstrate an active application connection.

## Inventory reconciliation

| Definition | Instances | Expansion |
|---|---:|---|
| [VPC and subnets](network.tf#L5-L36) | 7 | One VPC and three subnet tiers with two keys each |
| [Routing](network.tf#L38-L56) | 4 | Gateway, route table and two associations. The inline route belongs to the table |
| [Network controls](security.tf#L1-L41) | 8 | Three groups, one public ingress and two internal rule pairs |
| [Load balancing](main.tf#L11-L40) | 3 | ALB, target group and listener |
| [Compute and registrations](main.tf#L42-L65) | 4 | Two EC2 instances and two attachments |
| [Storage](main.tf#L67-L83) | 2 | DB subnet group and one Multi-AZ DB resource |

The local keys `a` and `b` are stable across the [subnets](network.tf#L14-L36), instances and attachments. A materialized inventory includes `aws_instance.app["a"]` and `aws_instance.app["b"]`. There are no child module calls.
<!-- infra-architecture:end -->
