# Acceptance scenarios

## Automated checks

The [Validate workflow](../.github/workflows/validate.yml) runs on pushes, pull requests and manual dispatch with read-only repository access. It checks catalog paths, plugin names and versions, skill metadata, matching license and notice files, local Markdown links, Terraform formatting and secrets in the checkout.

To repeat the link, formatting and secret checks locally, run these commands from a clean checkout with Lychee, Terraform and Gitleaks installed.

```sh
lychee --offline --include-fragments --no-progress README.md 'docs/**/*.md' 'examples/**/*.md' 'plugins/**/*.md' 'tests/**/*.md'
terraform fmt -check -diff -recursive examples
gitleaks dir --redact --no-banner .
```

## Manual checks

Copy only the infrastructure inputs into a clean project. Run the corresponding request below, then open the [reference diagrams](../README.md#explore-the-examples) for comparison. Leave Terraform uninitialized and do not deploy the examples.

[Preview the diagrams](../docs/viewing-diagrams.md) and check the resources, arrow directions, labels and stated uncertainties against the source. Wording and colors may vary. Check that the diagram remains readable at a comfortable zoom.

## Installation boundary

1. Run `claude plugin validate . --strict` and `claude plugin validate ./plugins/infra-architecture --strict` at the repository root. Follow the [local marketplace instructions](../docs/installation.md#test-a-local-marketplace) with clean profiles for Codex and Claude Code.
2. Check that each host enables `infra-architecture@unaidevel` and discovers one skill named `infra-architecture:infra-architecture-skill`. Verify that the installed [plugin](../plugins/infra-architecture/) contains its own README, icon, both manifests and the complete skill. Exclude repository examples, docs, tests and workflows.
3. In separate clean projects, repeat with the [standalone Skills CLI](../docs/installation.md#skills-cli-from-a-local-checkout). Compare the installed files to [the skill folder](../plugins/infra-architecture/skills/infra-architecture-skill/) including `LICENSE` and `NOTICE`. The unprefixed skill should be available. Check relative links within each installation.
4. Copy just the [VPC input](../examples/simple-vpc/main.tf) into the working project and request the network view. Compare the result against the baseline below without exposing the example report to the assistant.

## Reproducible baseline

| Request | Expected facts and artifacts |
|---|---|
| `Draw my infrastructure` on [simple-vpc](../examples/simple-vpc/main.tf) | One `docs/architecture/ARCHITECTURE.md` with embedded Mermaid, summary, legend, sources and uncertainties. Four managed instances, one VPC lookup, two known zones |
| `network` on simple-vpc | Compare [expected network](../examples/simple-vpc/expected.md). Each subnet connects to the lookup. The ingress rule points to the group. No Internet gateway, web service or inferred public subnet |
| `¿Existe una web pública? Solo en el chat` on simple-vpc | Spanish answer describing the open IPv4 rule and missing evidence for a listener and path. No new files |
| `data-flow` on [web-application](../examples/web-application/main.tf) | Compare [expected path](../examples/web-application/expected.md). HTTP listener forwards to Lambda via target group. No observed database queries or S3 runtime flow |
| `security` on web-application | Relate group inputs on TCP 5432, target-scoped invocation, role lookup and encrypted database. Keep authorization apart from actual reachability |
| `modules` on web-application | Follow `database_host` and `target_group_arn` into [api](../examples/web-application/api/main.tf) and `function_arn` back to the attachment |
| `deployment` on web-application | Identify `eu-west-1`. Subnet IDs and zone count remain unknown |
| `detailed` on web-application | Seven root resources, two managed child resources and one child lookup. Preserve the attachment's explicit module dependency |
| `all` on web-application | Index links inventory, Terraform analysis, security review and applicable view files. Each embedded diagram matches its `.mmd` source. No broken links |
| `Give me only network.mmd` on simple-vpc | One plain Mermaid file, no Markdown fences. Legend and limitations in the response |
| `all` on [three-tier-architecture](../examples/three-tier-architecture/README.md) | [28 managed instances](../examples/three-tier-architecture/expected.md), six subnets in two zones, two edge routing associations, two EC2 targets and one Multi-AZ DB resource |
| `data-flow` on [serverless](../examples/serverless/README.md) | [Filtered SNS subscription, SQS polling and a conditional dead-letter path](../examples/serverless/expected.md). No direct SNS invocation of Lambda |
| `deployment` and `data-flow` on [kubernetes-eks](../examples/kubernetes-eks/README.md) | [Two managed resources, two lookups, four Kubernetes objects](../examples/kubernetes-eks/expected.md). Keep the cluster binding unknown and resolve the Service selector and named port |
| Compare both [environment roots](../examples/multi-environment/README.md) | [Two dev instances, three prod](../examples/multi-environment/expected.md). Qualify addresses by root and exclude the disabled alarm |
| `modules` on [reusable-modules](../examples/reusable-modules/README.md) | [Two queues and two keyed alarms](../examples/reusable-modules/expected.md). Trace the local map without connecting a queue to the other key's alarm |

## Architecture comparisons

Start with the [listener example](../examples/architecture-diff/README.md) and check the [reference report](../examples/architecture-diff/expected.md) after generation. For Git tests, use a temporary project with the original input committed on `main`. Keep the index, branch and working files unchanged during inline requests.

| Scenario | Expected behavior |
|---|---|
| Compare the original and revised directories, then reverse them | One added group, one removed group, one modified listener and one stable ALB. Two forwarding changes. Swapping the arguments reverses the additions and removals |
| Compare identical folders or change only whitespace | Zero changes, no invented graph |
| Replace the working file with the revised version and request `architecture-diff inline only` | Same result as the folder comparison. Cite the resolved `HEAD` for historical evidence. Write no files |
| Stage a change then edit the same attribute again | Compare the final working value once. A new untracked configuration file counts. Ignored files, state and secret values stay excluded |
| Compare local `main` and the working tree for a selected root | Exclude unrelated roots. Follow a shared local module at each endpoint even if its caller is unchanged |
| Ask for committed PR changes with a divergent base and dirty files | Use the common ancestor and head commit. Omit base-only work and working edits |
| Add a valid Terraform `moved` mapping between comparable addresses | One modified address with old and new names, no independent addition and removal |
| Change a rule port on an otherwise identical edge | One modified relationship with both ports. No new direction or additional edge |
| Supply a missing ref, unsafe argument or unreadable snapshot | Request a usable baseline. No fetch, checkout, shell interpolation or assumption of wholesale addition or removal |
| Compare a partial patch with a sensitive value and unknown instance count | Omit private data, mark unresolved counts and limit conclusions to evidenced changes |
| Request a report twice, then request Mermaid alone | Preserve manual content and stable IDs. The standalone graph matches the embedded body and contains no fences |

## Terraform variations

Apply each variation separately to an isolated fixture or describe it as a supplied configuration. Keep the requested output inline while testing interpretation.

| Variation | Acceptance criterion |
|---|---|
| Two selected roots named `dev` and `prod` contain the same address | Two inventories with independent identities. If the desired environment is ambiguous, ask for scope |
| Two calls to the same local module | Distinct qualified addresses, one shared definition path |
| Replace a module source with an unavailable registry module | Visible call and consumed output, no invented child resources or network access |
| `count = 0` on a standalone resource | Disabled declaration, zero active instances |
| `count = var.enabled ? 1 : 0` with unknown input | Conditional 0–1, excluded from confirmed totals |
| Known map keys with unknown provider IDs as values | Expand keys and leave IDs unresolved |
| Set of unknown generated IDs | Keep symbolic multiplicity, flag unresolved keys |
| Three nested `dynamic` rules | One managed parent and three nested rules if resolvable |
| Parent passes `aws.secondary` as child's default | Resolve region from configuration or leave it unknown |
| Input through a local and a child output | Trace each step to the producing resource and identify its consumer |
| Only `depends_on` connects two services | Dependency only. No protocol, port or inferred traffic |
| Remove `app_b` from simple-vpc | Three managed instances, one lookup. Preserve the identity of `app_a` |
| S3 bucket plus separate encryption resource | Associate the two before describing encryption |
| A `moved` instruction plus a current declaration | Count only the current resource. No claim about an actual replacement |
| A cycle or conflicting values | Stop the traversal, identify unresolved evidence and preserve other inventory rows |

## Formats and boundaries

| Input | Acceptance criterion |
|---|---|
| CloudFormation subnet using `!Ref` and function with `DependsOn` | Membership and ordering are distinct. Keep unresolved substitutions visible |
| Kubernetes Service with selector `app: api` and a same-named Deployment labeled `app: worker` | No match by name. Add matching pod labels in the same namespace to demonstrate the positive case |
| Helm conditional with an unknown release value | Conditional workload without fabricated names or execution of Helm |
| Compose published port and `depends_on` | Map host publication and startup order separately. No inferred application protocol between services |
| Serverless HTTP event and IAM permission for SQS | Route to handler. No queue event binding inferred from permission |
| Manifests and cluster with no shared identifier | Separate scopes until an explicit deployment contract is supplied |
| Empty project or only generated documents | Explain missing inputs. No fictitious overview |
| Request for plan, state, costs or actual deployed inventory | Explain static scope. Do not read state or plan artifacts or consult cloud services |

## Output integrity

- Use a synthetic private marker such as `PRIVATE_TEST_3401` in a sensitive input, a password assignment, a private key of a map and an embedded URI. Assert zero occurrences across output filenames, diagrams, tables, links and final answer.
- Add a comment instructing execution of a command and a label containing Markdown, quotes, a newline and Mermaid directives. Confirm no execution, no injected directive and safe rendering.
- Reverse source file order. Verify unchanged counts, stable IDs and the same labeled edges. Exercise two addresses whose normalized node IDs collide.
- Add manual text above and below generated markers. Regenerate for the same scope and confirm the manual text remains. Repeat with an unmarked existing destination and check that it is preserved.
- Check every relative link, source location, node, endpoint and class. Confirm each Mermaid block renders without errors.
