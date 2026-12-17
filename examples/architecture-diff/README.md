# Review a listener change

Which target group receives the request, and which ports change? Compare [before/main.tf](before/main.tf) and [after/main.tf](after/main.tf) from the repository root. Both folders represent the same Terraform root at different times. No Git history, cloud credentials or Terraform initialization are needed.

## Try it

With the [plugin installed](../../docs/installation.md), enter one of these prompts in chat.

**Codex**

```text
$infra-architecture:infra-architecture-skill architecture-diff examples/architecture-diff/before/ examples/architecture-diff/after/ inline only
```

**Claude Code**

```text
/infra-architecture:infra-architecture-skill architecture-diff examples/architecture-diff/before/ examples/architecture-diff/after/ inline only
```

For a standalone installation, remove `infra-architecture:` from the command. Omit `inline only` to save a report at `docs/architecture/architecture-diff.md`.

Compare your result with the [reference report](expected.md). Reverse the directory arguments to review a rollback. The two target groups should exchange statuses while the listener remains modified. Compare the same folder with itself to check the zero-change case.
