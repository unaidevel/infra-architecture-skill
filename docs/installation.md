# Install the skill

[Home](../README.md) · [First diagram](usage.md) · [Troubleshooting](troubleshooting.md)

Choose **one method per assistant**. Use the marketplace for a personal plugin install or the standalone skill to control where files live. Only the optional Skills CLI needs Node.js. The skill itself has no runtime dependencies.

## Install from the marketplace

Run the commands for your assistant in a terminal. The `unaidevel` marketplace is hosted in this [public repository](https://github.com/unaidevel/infra-architecture-skill). Adding it registers the catalog. Installing the plugin makes the skill available in new sessions.

### Codex plugin

```sh
codex plugin marketplace add unaidevel/infra-architecture-skill
codex plugin add infra-architecture@unaidevel
codex plugin list --marketplace unaidevel
```

If your version offers installation through the plugin browser, open `/plugins` after adding the marketplace and select **Infrastructure Architecture**. See [Codex marketplaces](https://developers.openai.com/codex/plugins/build).

### Claude Code plugin

```sh
claude plugin marketplace add unaidevel/infra-architecture-skill
claude plugin install infra-architecture@unaidevel
claude plugin list
```

In an interactive Claude Code session, you can also use `/plugin marketplace add unaidevel/infra-architecture-skill` followed by `/plugin install infra-architecture@unaidevel`. See [Claude Code marketplaces](https://code.claude.com/docs/en/plugin-marketplaces).

### Test a local marketplace

For an unpublished checkout, substitute its absolute repository path for `unaidevel/infra-architecture-skill` in the marketplace add command. Quote paths containing spaces. Use the same install command. Test in a clean profile to avoid conflicts with an existing `unaidevel` catalog. The catalog points to [the plugin folder](../plugins/infra-architecture/), which excludes repository examples, tests and guides.

## Install from a local copy

For a standalone installation, the package is [plugins/infra-architecture/skills/infra-architecture-skill/](../plugins/infra-architecture/skills/infra-architecture-skill/). The destination paths below stay the same if you previously installed from `skills/infra-architecture-skill/`.

### Manual installation

1. Choose one destination below. Project paths are relative to the infrastructure project. Personal paths use your home directory (`$HOME` in PowerShell, `~` on macOS and Linux).
2. Create the destination directory. Copy the **contents** of the [skill folder](../plugins/infra-architecture/skills/infra-architecture-skill/) into it. Keep `SKILL.md`, `agents/`, `assets/`, `references/`, `LICENSE` and `NOTICE` together.
3. Confirm that `SKILL.md` is directly inside the destination. For example, a Codex project install ends at `.agents/skills/infra-architecture-skill/SKILL.md`.

| Assistant | This project | All your local projects |
|---|---|---|
| [Codex](https://developers.openai.com/codex/skills) | `.agents/skills/infra-architecture-skill/` | `~/.agents/skills/infra-architecture-skill/` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `.claude/skills/infra-architecture-skill/` | `~/.claude/skills/infra-architecture-skill/` |

The bundled `agents/openai.yaml` supplies display metadata. It stays inside the skill. The hidden `.agents/skills/` directory is where Codex discovers installed skills.

### Skills CLI from a local checkout

The [Skills CLI](https://github.com/vercel-labs/skills/blob/main/README.md) requires Node.js 22.20 or newer. Open a terminal in your **infrastructure project**. If the skill checkout is next to that project and named `infra-architecture-skill`, run the command for your assistant. Otherwise substitute the actual path to the checkout. The CLI discovers the package under `skills/` automatically.

**Codex**

```sh
npx skills add ../infra-architecture-skill --agent codex --project --copy
```

**Claude Code**

```sh
npx skills add ../infra-architecture-skill --agent claude-code --project --copy
```

Review the source and destination when prompted. The CLI may create `skills-lock.json` in the project. The `--copy` option keeps this installation independent of the source directory. Use `--global` in place of `--project` for a personal installation. On Windows, use `npx.cmd` if PowerShell blocks the `npx.ps1` launcher.

## Standalone skill from GitHub

Run this in the project you want to document and choose your assistant when prompted. The CLI discovers the skill in the [GitHub repository](https://github.com/unaidevel/infra-architecture-skill).

```sh
npx skills add unaidevel/infra-architecture-skill --project --copy
```

You can specify `--agent codex` or `--agent claude-code` as above. A GitHub installation uses the remote files. Local changes in a separate checkout are available only through the local installation method.

## Verify discovery

Open a new session in your infrastructure project. Enter the matching prompt in **chat**. The plugin adds the `infra-architecture:` prefix. A manual or Skills CLI installation uses the shorter name.

| Installation | Codex | Claude Code |
|---|---|---|
| Marketplace | `$infra-architecture:infra-architecture-skill overview` | `/infra-architecture:infra-architecture-skill overview` |
| Standalone | `$infra-architecture-skill overview` | `/infra-architecture-skill overview` |

There is no separate initialization command. If the repository contains multiple environments, include the one you want. If you have no infrastructure project yet, try the [guided example](usage.md#try-the-included-vpc).

## Update an existing installation

For Codex, refresh the marketplace with `codex plugin marketplace upgrade unaidevel` and check for updates in `/plugins`. For Claude Code, run `claude plugin marketplace update unaidevel` followed by `claude plugin update infra-architecture@unaidevel`. Start a new session after updating.

For a manual refresh, back up any edits and copy the current skill folder to the same destination. For a Skills CLI refresh, repeat the installation command. When switching to a plugin, check for existing personal and project copies to avoid duplicate skills.
