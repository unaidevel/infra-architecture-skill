# Install the skill

[Home](../README.md) · [First diagram](usage.md) · [Troubleshooting](troubleshooting.md)

Use **one** installation method. The assistant needs access to the project you want to document. The skill itself has no runtime dependencies. The optional CLI installer uses Node.js.

## Install from a local copy

Start with a complete checkout or extracted archive of this repository. Open the directory containing [SKILL.md](../SKILL.md), [references](../references/), [assets](../assets/) and [examples](../examples/). If the archive has a wrapper directory, go inside it first.

### Manual installation

1. Choose one destination below. Project paths are relative to the infrastructure project. Personal paths use your home directory (`$HOME` in PowerShell, `~` on macOS and Linux).
2. Create the destination directory. Copy `SKILL.md`, `references/`, `assets/`, `agents/`, `examples/`, `LICENSE` and `NOTICE` into it, keeping their relative paths. You can also include the README, docs and tests. Leave Git metadata out.
3. Confirm that `SKILL.md` is directly inside `infra-architecture-skill/`. A second nested copy of the repository folder prevents normal discovery.

| Assistant | This project | All your local projects |
|---|---|---|
| [Codex](https://developers.openai.com/codex/skills) | `.agents/skills/infra-architecture-skill/` | `~/.agents/skills/infra-architecture-skill/` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `.claude/skills/infra-architecture-skill/` | `~/.claude/skills/infra-architecture-skill/` |

The bundled `agents/openai.yaml` supplies display metadata. It stays inside the skill. The hidden `.agents/skills/` directory is where Codex discovers installed skills.

### Skills CLI from a local checkout

The [Skills CLI](https://github.com/vercel-labs/skills/blob/main/README.md) requires Node.js 22.20 or newer. Open a terminal in your **infrastructure project**. If the skill checkout is next to that project and named `infra-architecture-skill`, run the command for your assistant. Otherwise substitute the actual path to the checkout.

**Codex**

```sh
npx skills add ../infra-architecture-skill --agent codex --project --copy
```

**Claude Code**

```sh
npx skills add ../infra-architecture-skill --agent claude-code --project --copy
```

Review the source and destination when prompted. The CLI may create `skills-lock.json` in the project. The `--copy` option keeps this installation independent of the source directory. Use `--global` in place of `--project` for a personal installation. On Windows, use `npx.cmd` if PowerShell blocks the `npx.ps1` launcher.

## Install from GitHub

Use this shortcut when the [GitHub branch](https://github.com/unaidevel/infra-architecture-skill) contains the complete skill, including `assets/templates/` and `examples/`. From the project you want to document, choose the installed assistant when prompted.

```sh
npx skills add unaidevel/infra-architecture-skill --project --copy
```

You can specify `--agent codex` or `--agent claude-code` as above. A GitHub installation uses the remote files. Local changes in a separate checkout are available only through the local installation method.

## Verify discovery

Open a new assistant session in the target project. The following are **chat inputs**. A terminal would try to interpret them as shell syntax.

- **Codex CLI or IDE** — type `$` and select `infra-architecture-skill`, or check `/skills`. Enter `$infra-architecture-skill overview`.
- **Claude Code** — type `/infra-architecture-skill overview` and submit it.

There is no separate initialization command. If the repository contains multiple environments, include the one you want. If you have no infrastructure project yet, try the [guided example](usage.md#try-the-included-vpc).

For updates to a manual or copied installation, refresh the installed files from a trusted checkout. Keep your infrastructure and generated reports outside the skill directory. If you see duplicate entries, check for both a personal and a project installation.
