# Troubleshooting

[Home](../README.md) · [Installation](installation.md) · [Usage](usage.md) · [Viewing diagrams](viewing-diagrams.md)

## The assistant cannot find the skill

- For a marketplace install, check `codex plugin list --marketplace unaidevel` or `claude plugin list` in a terminal. Look for an enabled `infra-architecture@unaidevel`. If it is missing, verify that you completed both [marketplace registration and plugin installation](installation.md#install-from-the-marketplace).
- Start a new session from the infrastructure project. Use the [correct prompt](installation.md#verify-discovery) for your installation. Marketplace skills have the prefix `infra-architecture:`.
- For a standalone install, check the [destination](installation.md#manual-installation). The final path must end in `infra-architecture-skill/SKILL.md`, preserving case.
- If the installation includes only `SKILL.md`, restore the full [skill package](../plugins/infra-architecture/skills/infra-architecture-skill/), including `agents/`, `assets/` and `references/`.
- If an installer reports that it found no skills, verify the source path and distinguish the project you are documenting from the directory containing the skill.

## The report is missing, empty or incomplete

| Symptom | What to check |
|---|---|
| No file appeared | Read the final response for the actual destination. Inline requests and read-only sessions can return Markdown in chat |
| Wrong environment | Pass the exact root, such as `network environments/staging` |
| No resources found | Confirm the assistant can read your files. For examples or tests, name the folder explicitly. If necessary, attach a sanitized configuration |
| Modules have no internal nodes | Remote modules are opaque in static mode. Supply their source locally to inspect them |
| Only some views appear in `all` | Look at the omissions in the index. The selected files may lack a configured flow, module or security control |
| A resource count differs from a block count | Check `count`, `for_each`, disabled declarations, lookups and unknown keys in the inventory |
| An updated report has a different filename | Existing manual documents and reports for other scopes are preserved. Compare the scope and generated markers |
| A connection seems missing | Check for a configured integration. A dependency, shared network or permission alone does not establish a data flow |
| The comparison baseline is unavailable | Use an existing local ref or [two snapshot folders](usage.md#compare-architecture-changes). The skill cannot fetch a missing branch |
| The comparison includes unexpected commits | A named branch selects its exact tip. Ask for committed PR changes from the common ancestor to exclude working edits and changes unique to the base branch |

## I see code instead of a graph

First test the [minimal example](viewing-diagrams.md#markdown-versus-raw-mermaid). In VS Code confirm the file language is Markdown and open **Preview**. On GitHub switch from raw source to the rendered Markdown view. Both expect a fenced block labeled `mermaid`. Mermaid Live expects only the graph body.

If only one graph fails, isolate its block. Check for unmatched brackets, quotes, missing `end` lines or a second `flowchart` declaration. Ask the assistant to regenerate that view using simple Mermaid flowchart syntax while preserving the original evidence.

## The diagram is too crowded

Ask for a single view and a narrower scope, for example “Show only the network around the orders service and split the result by VPC.” Keep the resource inventory for details, and use the Markdown preview's zoom controls to inspect individual labels.
