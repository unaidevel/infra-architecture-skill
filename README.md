# Infra Architecture Skill

Turn infrastructure code into **Mermaid diagrams you can review alongside the code**. Ask Codex or Claude Code for a system overview, trace a request through a service, or inspect a network boundary. Each report includes a legend, source references and the questions the configuration leaves open.

[Install](docs/installation.md) · [Use the skill](docs/usage.md) · [Choose a view](docs/diagram-types.md) · [View diagrams](docs/viewing-diagrams.md) · [Troubleshoot](docs/troubleshooting.md)

## See a diagram first

Here is the configured request path in the [web application example](examples/web-application/expected.md).

```mermaid
flowchart LR
  n_lb("Internal ALB"):::network
  n_http("HTTP · 80"):::network
  n_group("Target group · orders-handler"):::network
  n_handler["Lambda · orders"]:::compute
  n_lb -->|listener| n_http
  n_http -->|forward| n_group
  n_group -->|Lambda target| n_handler
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
```

The [listener](examples/web-application/main.tf#L34-L43) forwards requests to a target group. The [attachment](examples/web-application/main.tf#L72-L77) registers the function. The function also receives a database address, but the repository contains no handler code showing a query. The request path therefore ends at Lambda.

For a network example, open the [shared VPC diagram](examples/simple-vpc/expected.md). Both examples are ordinary Markdown files. You can read them on GitHub or press **Ctrl+Shift+V** in a current VS Code window.

## Explore the examples

Each project includes Terraform inputs, a prompt for each assistant and a reference report. Try the prompt before opening the report. These are static analysis exercises and require no cloud credentials.

| Project | Question to explore | Reference |
|---|---|---|
| [Shared VPC](examples/simple-vpc/README.md) | Does an open ingress rule prove there is a public website? | [Network](examples/simple-vpc/expected.md) |
| [Web application](examples/web-application/README.md) | How does an internal ALB reach a Lambda function? | [Requests and access](examples/web-application/expected.md) |
| [Three-tier storefront](examples/three-tier-architecture/README.md) | Which subnets route to the Internet, and which ports connect the tiers? | [Network, flow and security](examples/three-tier-architecture/expected.md) |
| [Serverless invoices](examples/serverless/README.md) | Where do failed messages go? | [Delivery and permissions](examples/serverless/expected.md) |
| [Kubernetes on EKS](examples/kubernetes-eks/README.md) | Can you link a Kubernetes route to a specific cluster? | [Cluster and workload](examples/kubernetes-eks/expected.md) |
| [Multiple environments](examples/multi-environment/README.md) | Why does only production have an alarm? | [Root comparison](examples/multi-environment/expected.md) |
| [Reusable modules](examples/reusable-modules/README.md) | Which alarm watches each queue? | [Module bindings](examples/reusable-modules/expected.md) |

## First run

1. **Install once.** Follow the [installation guide](docs/installation.md) for your assistant. The Skills CLI discovers the [installable skill](plugins/infra-architecture/skills/infra-architecture-skill/) in this repository. For a manual install, copy that folder.
2. **Open your infrastructure project** in the assistant. Enter one of the prompts below in the assistant's chat.
3. **Open `docs/architecture/ARCHITECTURE.md`** in your project. Use [VS Code, GitHub or Mermaid Live](docs/viewing-diagrams.md) to see the rendered graph.

| Assistant | Prompt |
|---|---|
| Codex CLI or IDE | `$infra-architecture-skill overview` |
| Claude Code | `/infra-architecture-skill overview` |

For a specific environment, append its path, for example `network environments/prod`. Ask for `all` to generate the [full documentation package](docs/usage.md#full-package). Ask for “inline only” to preview the result without writing files.

## What gets installed

The [skill folder](plugins/infra-architecture/skills/infra-architecture-skill/) contains [SKILL.md](plugins/infra-architecture/skills/infra-architecture-skill/SKILL.md), agent metadata, reference guides, report templates and license notices. The [examples](examples/), [user guides](docs/) and [tests](tests/) stay in this repository. You can [try the VPC example](docs/usage.md#try-the-included-vpc) separately.

## What it reads

| Source | Coverage |
|---|---|
| Terraform and compatible OpenTofu configuration | Local modules, instances, inputs, outputs, provider bindings and dependencies |
| AWS | Network placement, load balancing, compute, event integrations, data stores and access controls |
| CloudFormation, Kubernetes, Helm, Docker Compose and Serverless | Basic analysis of visible declarations and relationships |

The skill reads local configuration. It does not initialize Terraform, deploy resources, retrieve state, render Helm charts or query your cloud account. You need no Terraform installation or cloud credentials to try it. Results depend on the files your assistant can read.

Review the generated documentation before sharing it. Resource names, network ranges and topology can be sensitive even when credentials are omitted.

## Validate changes

The [validation workflow](.github/workflows/validate.yml) checks skill metadata, license files, local links, Terraform formatting and secrets. Use the [manual acceptance scenarios](tests/scenarios.md#manual-checks) to test installation and review generated diagrams against the examples.

## License

Original work is licensed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution and the MIT terms covering the original diagram workflow.
