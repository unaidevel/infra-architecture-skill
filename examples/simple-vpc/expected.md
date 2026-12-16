<!-- infra-architecture:start -->
# Shared VPC · network

The [Terraform root](main.tf#L1-L42) declares **four managed instances and one lookup** in `eu-west-1`. Two subnets and a security group use the same VPC. Its ID is resolved by a tag lookup.

```mermaid
flowchart LR
  subgraph g_shared_eu_west_1["AWS · eu-west-1"]
    n_shared_vpc(["VPC · tag red-compartida"]):::external
    n_shared_subnet_app_a("app_a · eu-west-1a · 10.44.1.0/24"):::network
    n_shared_subnet_app_b("app_b · eu-west-1b · 10.44.2.0/24"):::network
    n_shared_sg_front{{"Group · entrada-web"}}:::security
    n_shared_ingress_https{{"Ingress · TCP 443 from 0.0.0.0/0"}}:::security
    n_shared_subnet_app_a -->|vpc_id| n_shared_vpc
    n_shared_subnet_app_b -->|vpc_id| n_shared_vpc
    n_shared_sg_front -->|vpc_id| n_shared_vpc
    n_shared_ingress_https -->|security_group_id| n_shared_sg_front
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef security fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows point to referenced objects. Blue nodes are subnets, amber nodes describe access controls and the gray VPC is a lookup.

| Terraform address | Evidence |
|---|---|
| `data.aws_vpc.shared` | [VPC selector](main.tf#L5-L10) |
| `aws_subnet.app["app_a"]` | [Zone and prefix](main.tf#L14), [VPC binding](main.tf#L19-L25) |
| `aws_subnet.app["app_b"]` | [Zone and prefix](main.tf#L15), [VPC binding](main.tf#L19-L25) |
| `aws_security_group.front` | [Group and VPC](main.tf#L27-L30) |
| `aws_vpc_security_group_ingress_rule.https` | [Source, ports and target group](main.tf#L32-L38) |

The two keys of [`subnet_ids`](main.tf#L40-L42) are known. Their IDs and the VPC address range require external information. The ingress rule admits any IPv4 source on TCP 443. Neither an attached workload nor a route or TLS listener is visible. Public reachability and subnet classification remain unknown.
<!-- infra-architecture:end -->
