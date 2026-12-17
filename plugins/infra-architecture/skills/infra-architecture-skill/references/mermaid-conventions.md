# Mermaid conventions

Use fenced `mermaid` blocks in Markdown and plain Mermaid source in `.mmd` files. Prefer widely supported `flowchart LR` for movement and `flowchart TB` for hierarchy. Use native shapes and text that remain meaningful without color, remote icons, JavaScript or custom renderers.

## Layout

- Start with the requested component or entrypoint. Order flows from source to destination. Put supporting dependencies beside their consumer.
- Give each subgraph a unique internal ID and a short quoted label. Group by verified membership. Avoid implying that global services or external clients live inside a VPC.
- A node belongs to one drawn container. Use labeled associations for shared membership. Avoid attaching links to an entire subgraph when a specific endpoint is known.
- Aim for roughly 6–12 visible nodes per overview panel. When labels overlap or crossings dominate, group by responsibility or split by boundary. Keep the full inventory available. Never truncate the inventory to meet a visual target.

## Identity and safe labels

Derive each ID from the root, qualified address and instance key. Use a prefix such as `n_` for nodes and `g_` for groups. Normalize punctuation to underscores, keep ASCII letters and digits, and disambiguate collisions by sorted full identity. Reuse IDs across views. Avoid reserved words such as lowercase `end` as IDs.

Keep raw Terraform addresses in the inventory. Use short human labels in the graph, such as `EC2 · orders` or `SQS · retries`. Preserve technical terms across languages. Use quoted labels. Replace line breaks and escape special characters with supported entities such as `#quot;` for quotes. Prefer plain descriptions when arbitrary text might break grammar. Never insert raw user-controlled syntax, HTML, directives, `click` links or styles.

## Shapes and palette

For [architecture comparisons](architecture-diff.md#draw-the-change), retain the shapes and use change status for color. The palette below applies to single snapshots.

| Category | Shape | Fill | Border |
|---|---|---|---|
| Network and routing | Rounded rectangle | `#DBEAFE` | `#1D4ED8` |
| Workload or module | Rectangle | `#DCFCE7` | `#15803D` |
| Persistent data | Cylinder | `#EDE9FE` | `#6D28D9` |
| Security or policy | Hexagon | `#FEF3C7` | `#B45309` |
| External or unresolved | Stadium | `#F1F5F9` | `#475569` |

Use dark text (`#0F172A`) on these fills. Include only the classes needed in the current graph. Use solid arrows for direct or traceable configured relationships and dotted arrows for conditional or incomplete ones. Label the condition. Never use a dotted arrow for a purely guessed relationship.

## Pattern

```mermaid
flowchart LR
  n_orders_client(["External client"]):::external
  subgraph g_orders["Orders service"]
    n_orders_api("API route"):::network
    n_orders_handler["Function · submit"]:::compute
    n_orders_table[("Table · orders")]:::data
    n_orders_role{{"IAM role · submit"}}:::security
  end
  n_orders_client -->|POST /orders| n_orders_api
  n_orders_api -->|invokes| n_orders_handler
  n_orders_handler -->|execution role| n_orders_role
  n_orders_role -->|allows PutItem| n_orders_table
  classDef network fill:#DBEAFE,stroke:#1D4ED8,color:#0F172A
  classDef compute fill:#DCFCE7,stroke:#15803D,color:#0F172A
  classDef data fill:#EDE9FE,stroke:#6D28D9,color:#0F172A
  classDef security fill:#FEF3C7,stroke:#B45309,color:#0F172A
  classDef external fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Here the last edge denotes an IAM grant. A flow-only view would end at the function unless there were evidence of a write path. This pattern is illustrative and supplies no facts about the user's project.

## Final checks

Check brackets, quotes, subgraph closures, unique IDs, class names and edge endpoints. Match each edge to recorded evidence. Put the legend in adjacent Markdown, including arrow direction, dotted-line meaning and external boundaries. If using a host-native preview, check readability there. Report syntax review separately from actual rendering.
