# Choose the question before the diagram

Use one inventory per snapshot for all views. Keep node identities consistent across views, but change the included facts and arrow semantics to match the question. For [architecture-diff](architecture-diff.md), compare two inventories using the same view semantics on both sides.

| View | Question and minimum evidence | Display |
|---|---|---|
| `overview` | What exists and how does it fit together? At least one identifiable component | Group services by confirmed system boundaries. Fold rules, attachments and implementation detail into the owning component |
| `detailed` | What depends on what? Addressable declarations | Every in-scope resource and lookup, isolated nodes included. Consumer → prerequisite with field or dependency label |
| `network` | Where can endpoints be placed or routed? Address space, interfaces, networks, routes or network associations | Containment, effective routes, gateways and filters. Distinguish permitted access from forwarding |
| `security` | Which identities or peers have a configured grant? A permission, rule or trust relationship | Principal → role, identity → resource, allowed source → protected group or destination. Label effect, conditions, direction and ports |
| `data-flow` | How are requests, messages or data passed? A configured endpoint, event binding or integration | Sender → receiver. Label protocols, actions and events. End the path where evidence ends |
| `deployment` | Where does each workload belong? A declared deployment boundary or placement | Root, account, region, zone, cluster, namespace or runtime. Distinguish possible placement from running replicas |
| `modules` | How does configuration cross module boundaries? A module call or a selected module definition | Caller → child for calls. Producer → consumer for values, with output and input names. Include opaque external modules |

## Selection rules

- A general request gets `overview`. A targeted question takes priority over an unspecified default. Treat "dependencies" as `detailed` and "how requests travel" as `data-flow`.
- For a component focus, include just enough upstream and downstream context to explain the component. Mark out-of-scope neighbors as external to the view.
- For selected multiple views, use one heading and legend per view. For `all` consider each row in table order. Explain missing evidence once in the index. Avoid seven copies of the same graph.
- A mapping from a module to another module is useful even if the second module's source is missing. A module with only resources and no calls can show its exposed inputs and outputs if explicitly selected.
- If an overview and detailed view coincide in a small project, reuse the diagram and cross-reference it. For large graphs split at verified boundaries and carry matching connection IDs across panels.
- Keep a request for a diagram focused on visualization. Add a security review on request or in `all` when there is security evidence. Avoid unrelated cost analysis, deployment advice or policy audits.
