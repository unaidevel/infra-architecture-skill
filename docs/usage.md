# Generate your first diagram

[Home](../README.md) · [Installation](installation.md) · [View guide](diagram-types.md) · [Preview diagrams](viewing-diagrams.md)

## Try the included VPC

The examples live in this repository and are separate from the installed skill. Open the [sample Terraform file](../examples/simple-vpc/main.tf) on GitHub or in a checkout, then save its contents as `demo/main.tf` in your working project. With a personal installation you can also open this repository and substitute `examples/simple-vpc` for `demo` below.

Choose your installation type and enter the prompt in chat.

| Installation | Codex | Claude Code |
|---|---|---|
| Marketplace | `$infra-architecture:infra-architecture-skill network demo` | `/infra-architecture:infra-architecture-skill network demo` |
| Standalone | `$infra-architecture-skill network demo` | `/infra-architecture-skill network demo` |

Open `docs/architecture/network.md` in your working project and [preview the diagram](viewing-diagrams.md). Compare it with the [example report](../examples/simple-vpc/expected.md). The layout and wording may vary. Check these three facts.

1. Two subnets reference one existing VPC. The VPC is a lookup.
2. The two subnets, one security group and one ingress rule give **four managed instances**.
3. The rule admits IPv4 traffic on TCP 443. The files do not establish that a public website is reachable.

If your assistant lacks direct file readers, attach the sample or paste its text in chat. Ask for the same view inline. You can save the returned Markdown yourself if the assistant cannot write files.

## Use your own project

Open the root of the infrastructure project. Use the same skill name as in the table above. Choose a [view](diagram-types.md), then give a path, environment or service. The following examples show the rest of the prompt.

| Prompt after the skill name | Expected result |
|---|---|
| `overview` | System diagram, short inventory, legend and gaps |
| `network environments/prod` | Network boundaries and routes for a single environment |
| `security services/orders` | Grants, trust relationships and access boundaries relevant to orders |
| `How do requests reach the orders function? Show only the configured path.` | Focused data flow with evidence |
| `modules modules/networking` | Inputs, outputs and module relationships for that definition |
| `List the resource inventory only.` | Inventory without other views |
| `Show deployment and network inline only.` | Both views in chat, no file writes |
| `Save only the network diagram as docs/maps/prod.mmd.` | Standalone Mermaid source in the requested location |

Ask in your preferred language. Keep file paths and Terraform identifiers exact. For large repositories, specify the root to prevent ambiguity between development and production. A selected module without a caller describes a definition and may leave placement unresolved.

## Compare architecture changes

Use `architecture-diff` after the [skill name for your installation](installation.md#verify-discovery). For example, to review one environment in chat with the marketplace plugin, enter either prompt.

**Codex**

```text
$infra-architecture:infra-architecture-skill architecture-diff main environments/prod inline only
```

**Claude Code**

```text
/infra-architecture:infra-architecture-skill architecture-diff main environments/prod inline only
```

| Request after the skill name | Comparison |
|---|---|
| `architecture-diff` | Local `HEAD` against current working files |
| `architecture-diff main` | Local `main` against current working files, including commits on your branch |
| `architecture-diff main environments/prod` | Only the selected root and its dependencies on each side |
| `architecture-diff before/ after/` | Two directories in order, without Git |
| `Show the committed architecture changes in this PR from main to HEAD` | Common ancestor of the two revisions against `HEAD`, excluding working edits |

The working side includes tracked changes and eligible untracked configuration. Staged and unstaged edits to the same file count once using its current contents. A named ref uses the local snapshot. The skill never fetches a branch or switches your checkout. If your assistant lacks read-only Git access, supply [two folders](../examples/architecture-diff/README.md) or both sets of files.

Open `docs/architecture/architecture-diff.md` for the diagram, resource and connection totals, source evidence and limitations. Ask for `inline only` to avoid writing a file, or request separate before and after panels. The comparison covers declarations. It cannot establish deployed changes or predict what Terraform will replace. A complete comparison with no architectural changes returns a summary without a diagram. The single-snapshot `all` mode skips comparisons.

## Where the files go

Unless you supply a destination, look under `docs/architecture/` in the target project. The default overview is `ARCHITECTURE.md`. A single named view uses its name, such as `security.md` or `data-flow.md`. Multiple named views produce separate documents. Select `all` for an index and linked package.

### Full package

Append `all environments/prod` to the [skill name for your installation](installation.md#verify-discovery). A typical output for a Terraform project with security evidence looks like this.

```text
docs/architecture/
├── ARCHITECTURE.md
├── RESOURCE_INVENTORY.md
├── TERRAFORM_ANALYSIS.md
├── SECURITY_REVIEW.md
└── diagrams/
    ├── overview.mmd
    ├── detailed.mmd
    ├── network.mmd
    ├── security.mmd
    ├── data-flow.mmd
    ├── deployment.mmd
    └── modules.mmd
```

Start with `ARCHITECTURE.md`. It embeds the diagrams and links to the reports and editable sources. The skill omits unsupported views, can reuse equivalent diagrams and can split a large view into several files. The index explains omissions.

## Update an existing report

Run the same request again after changing the infrastructure code. Keep your own commentary outside the generated region marked by `<!-- infra-architecture:start -->` and `<!-- infra-architecture:end -->`. The skill preserves unrelated text and may use a separate filename when the previous document covers a different scope.

Review the reported file paths and changes before committing. Check each new connection against its supporting field. A change to the diagram describes the source files available at generation time. Confirming deployed behavior requires separate operational evidence.
