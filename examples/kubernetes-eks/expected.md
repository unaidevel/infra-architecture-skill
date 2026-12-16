<!-- infra-architecture:start -->
# Catalog · cluster and workload views

[Terraform](main.tf#L1-L50) declares **two managed resources and two IAM lookups** in `eu-west-1`. The separate [Kubernetes manifest](workload.yaml#L1-L62) declares **four objects**. The files do not establish which cluster receives the manifest.

## Cluster placement

```mermaid
flowchart TB
  subgraph g_platform["AWS · eu-west-1"]
    n_nodes["Managed group · apps"]:::compute
    n_cluster("EKS · platform · private API"):::network
    n_subnets(["Subnet IDs · supplied"]):::external
    n_control_role(["Control plane role"]):::external
    n_node_role(["Node role"]):::external
    n_nodes -->|cluster_name| n_cluster
    n_cluster -->|role_arn| n_control_role
    n_nodes -->|node_role_arn| n_node_role
    n_cluster -->|VPC configuration| n_subnets
    n_nodes -->|placement| n_subnets
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Arrows point to deployment prerequisites. The [private API configuration](main.tf#L22-L32) disables public endpoint access. The [managed node group](main.tf#L34-L46) requests three nodes within a range of two to six. Node capacity is distinct from Terraform resource count and pod replicas.

The [subnet validation](main.tf#L5-L12) requires two distinct IDs. Their zones and route tables remain unknown. Both [IAM roles](main.tf#L14-L20) are looked up, with policy contents outside this scope.

## Kubernetes routing

```mermaid
flowchart LR
  subgraph g_storefront["Namespace · storefront · target cluster unknown"]
    n_ingress("Ingress · shop.example.com"):::network
    n_service("ClusterIP · catalog-internal"):::network
    n_pods["Deployment pod template · catalog"]:::compute
    n_ingress -->|/catalog prefix to port 80| n_service
    n_service -->|app = catalog · http 8080| n_pods
  end
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
```

Arrows describe routing by configuration. The [Ingress](workload.yaml#L46-L62) references the [Service](workload.yaml#L33-L43) by name and port. Its selector matches [pod labels](workload.yaml#L14-L19) and its named target port resolves to [8080](workload.yaml#L20-L30). The [Deployment](workload.yaml#L7-L13) requests two replicas in the declared [namespace](workload.yaml#L1-L4).

No controller installation, DNS record, cluster binding, live endpoints or running pods are demonstrated. A selector change can break the second arrow without changing the first.
<!-- infra-architecture:end -->
