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
| [Architecture diff](examples/architecture-diff/README.md) | Did the listener port change or just its destination? | [Before and after](examples/architecture-diff/expected.md) |

## First run

Install **once** from the `unaidevel` marketplace. Run the commands for your assistant in a terminal, then start a new session in your infrastructure project.

**Codex**

```sh
codex plugin marketplace add unaidevel/infra-architecture-skill
codex plugin add infra-architecture@unaidevel
```

**Claude Code**

```sh
claude plugin marketplace add unaidevel/infra-architecture-skill
claude plugin install infra-architecture@unaidevel
```

Enter the matching prompt in chat. For project-only installs, see the [standalone skill options](docs/installation.md#install-from-a-local-copy).

| Assistant | Marketplace plugin | Standalone skill |
|---|---|---|
| Codex | `$infra-architecture:infra-architecture-skill overview` | `$infra-architecture-skill overview` |
| Claude Code | `/infra-architecture:infra-architecture-skill overview` | `/infra-architecture-skill overview` |

Open `docs/architecture/ARCHITECTURE.md` in your project. Use [VS Code, GitHub or Mermaid Live](docs/viewing-diagrams.md) to see the rendered graph.

For a specific environment, append its path, for example `network environments/prod`. Ask for `all` to generate the [full documentation package](docs/usage.md#full-package). Ask for “inline only” to preview the result without writing files.

## Review infrastructure changes

Replace `overview` in the prompt with `architecture-diff main inline only` to compare local `main` with your working files. The diagram labels added, modified and removed components and shows how their connections changed. For a comparison without Git, [try two sample folders](examples/architecture-diff/README.md). See the [comparison guide](docs/usage.md#compare-architecture-changes) for baseline selection and output options.

## What gets installed

Both marketplaces install the same [plugin](plugins/infra-architecture/) with one [skill](plugins/infra-architecture/skills/infra-architecture-skill/), two manifests, an icon and a short guide. A standalone install copies just the skill, including its references, templates and license notices. The [examples](examples/), [user guides](docs/) and [tests](tests/) stay outside the package. You can [try the VPC example](docs/usage.md#try-the-included-vpc) separately.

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
