# Troubleshooting

[Home](../README.md) · [Installation](installation.md) · [Usage](usage.md) · [Viewing diagrams](viewing-diagrams.md)

## The assistant cannot find the skill

- Check the [installation path](installation.md#manual-installation) for the assistant and scope you chose. The final path must end in `infra-architecture-skill/SKILL.md`, preserving case.
- Open a new session from the infrastructure project. For Codex CLI or IDE check `/skills` or the `$` menu. For Claude Code type `/infra-architecture-skill`.
- If the installation includes only `SKILL.md`, restore the full [skill package](../plugins/infra-architecture/skills/infra-architecture-skill/), including `agents/`, `assets/` and `references/`. The examples, docs and tests are intentionally separate.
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

## I see code instead of a graph

First test the [minimal example](viewing-diagrams.md#markdown-versus-raw-mermaid). In VS Code confirm the file language is Markdown and open **Preview**. On GitHub switch from raw source to the rendered Markdown view. Both expect a fenced block labeled `mermaid`. Mermaid Live expects only the graph body.

If only one graph fails, isolate its block. Check for unmatched brackets, quotes, missing `end` lines or a second `flowchart` declaration. Ask the assistant to regenerate that view using simple Mermaid flowchart syntax while preserving the original evidence.

## The diagram is too crowded

Ask for a single view and a narrower scope, for example “Show only the network around the orders service and split the result by VPC.” Keep the resource inventory for details, and use the Markdown preview's zoom controls to inspect individual labels.
