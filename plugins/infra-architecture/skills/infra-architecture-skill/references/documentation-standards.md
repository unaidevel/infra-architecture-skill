# Deliver and refresh the documentation

Use the project's root as the base for output. Keep paths relative and follow an explicit destination. Write in the user's language. Templates describe the structure. Replace every placeholder, remove unused sections and adapt headings. Never copy illustrative data into a result.

## Output selection

| Request | Default delivery under `docs/architecture/` |
|---|---|
| General overview | `ARCHITECTURE.md` with embedded Mermaid, brief inventory, evidence, legend and gaps |
| `architecture-diff` | `architecture-diff.md` using the [comparison template](../assets/templates/architecture-diff.md) and [comparison rules](architecture-diff.md) |
| One named view other than overview | `<view>.md` with the requested diagram, relevant inventory and evidence |
| Several named views | One Markdown file per requested view using the same naming rules |
| Inventory only | `RESOURCE_INVENTORY.md` |
| Security review | `SECURITY_REVIEW.md` and a security diagram when supported |
| Standalone Mermaid | `diagrams/<view>.mmd` for each requested, supported view. Supply the legend and gaps in the response |
| Inline only | Return requested content in chat without file writes |
| `all` | The linked package below |

Use the [architecture template](../assets/templates/architecture.md) for a single snapshot view or package index. Replace `{{fenced_mermaid_diagram}}` with a complete Mermaid code fence as shown in the [visual guide](mermaid-conventions.md). If a target is ambiguous, ask for the desired scope before writing. If file writing is unavailable, supply the Markdown inline and clearly indicate that no files were written.

## Full package

- `ARCHITECTURE.md` includes the scope, overview, navigation, sources, assumptions and omissions. Embed supported graphs in Mermaid fences for preview. Keep source links adjacent to each diagram.
- `diagrams/<view>.mmd` contains the exact Mermaid body for each distinct supported diagram. Use the view names from [diagram types](diagram-types.md). For split diagrams use deterministic suffixes such as `network-prod` and list each in the index.
- `RESOURCE_INVENTORY.md` follows the [inventory template](../assets/templates/inventory.md). Include every declaration and resolved instance with reconciled totals, regardless of visual grouping.
- `TERRAFORM_ANALYSIS.md` applies when Terraform is present. Document roots, module calls and bindings, selected provider aliases, safe input and output contracts, instance expansion and unresolved dependencies. Include paths and supporting fields.
- `SECURITY_REVIEW.md` follows the [security template](../assets/templates/security-review.md) when there are visible security controls or findings. Explain missing evidence in the index otherwise.

For multiple independent roots requested together, use a section and separately named diagrams per root. Avoid linking roots without a declared contract. Never leave a link to a skipped output.

## Traceability

In single-view mode group rows by functional component and include a count plus representative source links. In detailed mode list every address. Record source as `path:line` or range, using relative Markdown links from the generated document. For a known Git repository revision, immutable links are also suitable. If line numbers are unavailable, give the block address or JSON path. Never make up a revision, line or URL.

Every diagram node must correspond to inventory entries, a named grouping, or an explicitly identified external peer. Preserve evidence for arrows in a compact table or adjacent prose. For instance, an input reference supports a dependency and a listener action supports forwarding. Mark unknown or conditional relationships explicitly.

## Regeneration

1. Read existing destination documents before writing. Keep user-owned sections and unrelated files intact. Mark generated Markdown regions with `<!-- infra-architecture:start -->` and `<!-- infra-architecture:end -->`. Replace only the matching region for the selected scope.
2. If a destination is already used for manual content, a different scope, or a more complete package than requested, write a separate, clearly scoped sibling using the view and scope in its name. Apply the same rule to unknown standalone Mermaid files. Do not delete stale files. Report any that are no longer linked.
3. Reuse public identifiers and stable ordering. Link only existing relative targets, with the correct filename case. Do not include timestamps or arbitrary counters that create churn unless requested.
4. Check declared versus materialized counts, sensitive data, diagram syntax, legends, source references and consistency between embedded and standalone Mermaid. Report checks actually performed and any gaps.
