# Infrastructure Architecture

Generate Mermaid diagrams and Markdown reports from local infrastructure code. Ask for a network map, trace a request, or compare the security boundaries of two services. The skill links components to source files and calls out missing evidence. It requires no cloud credentials or Terraform initialization.

Install from the `unaidevel` marketplace. In Codex CLI, run `codex plugin marketplace add unaidevel/infra-architecture-skill` followed by `codex plugin add infra-architecture@unaidevel`. In recent Claude Code sessions, use this shortcut.

```text
/plugin install infra-architecture --marketplace unaidevel/infra-architecture-skill
```

Open your infrastructure project in a new session. Try one of these prompts.

- **Codex** `$infra-architecture:infra-architecture-skill overview`
- **Claude Code** `/infra-architecture:infra-architecture-skill overview`

Replace `overview` with `network environments/prod inline only` to see a network diagram in chat. Otherwise, open `docs/architecture/ARCHITECTURE.md` in your project to preview the overview.

To review changes, replace `overview` with `architecture-diff main inline only`. This compares local `main` to the current working files using read-only Git access. Use `architecture-diff before/ after/` for two directories without Git. The default comparison report goes to `docs/architecture/architecture-diff.md`. It covers declared resources and connections, without predicting deployment actions.

See the [installation guide](https://github.com/unaidevel/infra-architecture-skill/blob/main/docs/installation.md), [license](skills/infra-architecture-skill/LICENSE) and [attribution](skills/infra-architecture-skill/NOTICE).
