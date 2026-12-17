# Choose a diagram

[Home](../README.md) · [Usage](usage.md) · [Preview diagrams](viewing-diagrams.md)

Start with the question you need to answer. Use these view names after the skill name in Codex or Claude Code.

| View | Question | How to read it |
|---|---|---|
| `overview` | What are the main pieces of this system? | Related resources can appear as one component. Start here for onboarding |
| `detailed` | Which object depends on this resource? | Arrows point from consumer to prerequisite. Check the source field on each link |
| `network` | Where does this subnet route traffic? | Look for placement, route tables, next hops and filters. Check IPv4 and IPv6 separately |
| `security` | Which principals or network peers have a configured grant? | Follow the trust, permission or group association label. Additional policies may affect access |
| `data-flow` | Where does a request or message go? | Follow the configured sender-to-receiver path. Unverified hops are left out |
| `deployment` | Where can workloads run? | Look for accounts, regions, zones, clusters or namespaces. Configured capacity can differ from running instances |
| `modules` | How does one Terraform module supply values to another? | Call arrows identify child modules. Value arrows connect producers to consumers |
| [`architecture-diff`](usage.md#compare-architecture-changes) | Which resources and relationships changed? | Compare two snapshots. Read before-only and after-only arrows separately |
| `all` | What can we document for a handover? | Open the [package index](usage.md#full-package) and follow each supported view |

## One application, three different answers

In the [orders example](../examples/web-application/expected.md), the same files answer several questions.

- **Data flow** follows the HTTP listener and target group to Lambda. The handler implementation is outside the project.
- **Security** shows permission for the load balancer to invoke the function and a group rule permitting TCP 5432.
- **Modules** shows the database address passed to the function and the function ARN returned to the parent for registration.

These facts establish the configured request path, a permission and a value binding. They do not prove that the function successfully connects to PostgreSQL.

## Read the legend

In an [architecture diff](../examples/architecture-diff/expected.md), colors indicate change status. Green means added, amber means modified, red means removed and gray means unchanged context. Text labels carry the same information. A removed arrow belongs only to the baseline.

The default shapes distinguish network components, workloads, persistent data, access controls and external objects. A dotted arrow marks a conditional or incomplete relationship supported by some evidence. Check the label and the report's limitations before interpreting it. If a view is crowded, ask for a single service or environment and its immediate neighbors.
