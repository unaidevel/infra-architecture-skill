# EKS and a catalog workload

What does Terraform provision, and which workload handles the catalog route?

[main.tf](main.tf) defines an EKS cluster and node group using supplied subnets and existing IAM roles. [workload.yaml](workload.yaml) is a separate Kubernetes manifest with a placeholder application image. No release configuration binds it to a specific cluster.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill deployment examples/kubernetes-eks inline only
```

```text
/infra-architecture-skill deployment examples/kubernetes-eks inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Ask for a `data-flow` view too. In a scratch copy change only the Service selector. The route still targets the Service, but the previous pod match should disappear.
