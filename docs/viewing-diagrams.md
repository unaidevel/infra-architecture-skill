# View Mermaid diagrams

[Home](../README.md) · [Usage](usage.md) · [Troubleshooting](troubleshooting.md)

For a quick test, open [the shared VPC report](../examples/simple-vpc/expected.md). You should see two subnets, one security group, one rule and a VPC lookup. You can view this example without installing the skill.

| What you have | Easiest way to view it |
|---|---|
| A local Markdown report (`.md`) | Open VS Code's Markdown preview |
| A Markdown report on GitHub | Open the file in the repository's rendered view |
| A standalone Mermaid file (`.mmd`) | Open the companion Markdown report, or put the source in a Mermaid block as shown below |
| A diagram returned in chat | Save the Markdown block to a `.md` file or copy its contents into Mermaid Live if safe to share |

## VS Code

1. Open a Markdown file such as `docs/architecture/ARCHITECTURE.md`. Click inside the editor.
2. Press **Ctrl+Shift+V** on Windows or Linux, or **Cmd+Shift+V** on macOS. You can also right-click the file's editor tab and select **Open Preview**.
3. To keep the source visible alongside the preview, press **Ctrl+K**, release the keys, then press **V**. On macOS use **Cmd+K**, then **V**.
4. Save edits and inspect the preview. Hover over the diagram for zoom and pan controls where available.

Current VS Code versions have [built-in Mermaid support](https://code.visualstudio.com/docs/languages/markdown#_mermaid-diagram-rendering). If the preview shows only code, check the Markdown block below and update VS Code before installing an extension.

## GitHub

1. Review the report for private information and check who has access to the repository.
2. For your own reports, include the Markdown and any linked files in the branch you share. Preserve relative paths. For the included examples, just open their `expected.md` files on GitHub.
3. Select the correct branch and open the `.md` file in the rendered view. Leave **Raw** or **Code** view if you see only source text.

[GitHub renders Mermaid blocks in Markdown](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams). Use the Markdown index for a full package. A standalone `.mmd` file may display as source.

## Mermaid Live Editor

Use the [Mermaid Live Editor](https://mermaid.live/) for public or sanitized diagrams. Keep private network details, resource identifiers and internal topology in a local preview unless your organization permits sharing them with an external service.

1. In a Markdown file, copy **only the lines between** the opening and closing triple backticks. Start with `flowchart LR` or `flowchart TB` and include any `classDef` lines. For a `.mmd` file, copy all its text.
2. Replace the sample in the editor's **Code** panel. Paste one diagram at a time.
3. Check the preview and use the export controls to save an SVG or PNG. Save the original Mermaid text if you want to edit it later. See the [Mermaid Live Editor guide](https://mermaid.js.org/intro/getting-started.html).

## Markdown versus raw Mermaid

For **VS Code or GitHub**, save this entire example in a Markdown file, including the two fence lines.

````markdown
```mermaid
flowchart LR
  n_listener("HTTP listener") -->|forwards| n_handler["Orders function"]
```
````

For **Mermaid Live or a standalone `.mmd` file**, use only these two lines.

```text
flowchart LR
  n_listener("HTTP listener") -->|forwards| n_handler["Orders function"]
```

Both versions should show one arrow labeled “forwards” from the HTTP listener to the orders function.
