# Compare declared architecture

## Choose two snapshots

Read the request after the skill name. Strip delivery instructions such as `inline only` before resolving arguments. Respect quoted paths.

| Request | Before | After |
|---|---|---|
| `architecture-diff` | Local `HEAD` | Current working files |
| `architecture-diff main` | Exact local ref `main` | Current working files |
| `architecture-diff main environments/prod` | That path at `main` | Same path in the working tree |
| `architecture-diff before/ after/` | First local directory | Second local directory |

For two directory arguments use explicit paths such as `./old` and `./new` or trailing separators. If a ref and directory collide and the intent is unclear, ask which to use. Accept two explicitly identified Git revisions or supplied before/after files in natural language. Keep directory comparisons independent of Git. A request for a PR's committed changes uses the common ancestor of the named base and head through the head commit. State that choice and exclude unrelated working edits.

Identify both endpoints and the selected scope before counting. If either endpoint is unavailable, ask for a local ref or two snapshots. Never replace a missing baseline with an empty inventory, a different branch or an earlier generated report. An exhaustive listing can establish that a specific path was added or removed in a valid snapshot. A partial patch supports only the changes it shows.

## Read local Git snapshots

Prefer the host's read-only revision and file tools. If necessary and permitted, use only these Git operations from the authorized repository root. Prefix each with `git --no-pager --no-lazy-fetch --no-optional-locks -c core.fsmonitor=false`. If these safeguards are unavailable, use supplied snapshots. Pass arguments literally, without shell interpolation. Accept only simple local names, commit IDs or `HEAD`. Reject option-like arguments, revision expressions, ambiguous refs and paths outside the project.

- `rev-parse --verify --end-of-options <ref>^{commit}` resolves each ref once. Append the fixed commit suffix to the validated ref as a single argument. Use the resulting full IDs thereafter.
- `merge-base <base-id> <head-id>` applies only to a requested common-ancestor comparison.
- `ls-tree -r -z <commit-id>` lists paths, modes and object IDs. Select relevant regular configuration files before using `cat-file blob <blob-id>` to read each permitted object. Skip symlinks, submodules, generated and sensitive files. Read local module definitions from the same revision as their caller.
- `ls-files -z --cached --others --exclude-standard` lists candidates for the working side. Read the actual local files with the host's file reader. Include tracked edits and eligible untracked files. A staged edit later changed on disk counts once in its final form. Distinguish confirmed deletions from unreadable files and unresolved conflicts.

Never switch branches, stage changes, fetch objects or execute repository code. If a base exists only on a remote server, request a local snapshot. Keep historical content subject to the same privacy rules as current files.

## Compare facts

1. Build separate inventories and directed relationships with the applicable source guides. Align equivalent roots relative to each snapshot. Preserve environment, module instance, resource type, name and instance key. For Kubernetes use kind, namespace and name within the correct cluster scope. A filename change alone leaves identity intact.
2. Count each comparable instance once, including unchanged instances omitted from the diagram. **Added** and **removed** require evidence of absence on the opposite side. **Modified** requires a changed architectural property, binding or declared relationship on the owning instance. Ignore formatting, comments and equivalent expression rewrites. A changed edge alone does not modify both endpoints.
3. Pair an explicit, unambiguous Terraform `moved` mapping as one modified address and show both names. Never infer a rename from similar labels. Keep unknown multiplicities, opaque modules and uncertain matches in a separate unresolved list. Separate managed objects from lookups and external peers. Reconcile before = removed + modified + unchanged and after = added + modified + unchanged for the comparable set.
4. State which relationships you count. Use the same scope on both sides. Count each distinct directed hop once, including unchanged bindings such as load balancer → listener in a request path. Keep dependencies, permissions and forwarding separate. A changed port, permission or filter on the same connection is one modified edge with old and new values. A new destination removes the original edge and adds another.
5. Cite both sides of modifications, the old side of removals and the new side of additions. Use relative links for accessible files. Cite historical evidence as revision, path and line range or block address when immutable links are unavailable. Never link an old line to today's file. Exclude private values from all evidence and labels.

## Draw the change

Use the [comparison template](../assets/templates/architecture-diff.md) and [delivery rules](documentation-standards.md). Default to one combined flowchart with changed nodes, changed relationships and only the unchanged neighbors needed to understand them. Keep stable IDs and the [standard shapes](mermaid-conventions.md). Include only the classes used.

```text
classDef added fill:#DCFCE7,stroke:#15803D,color:#0F172A
classDef modified fill:#FEF3C7,stroke:#B45309,color:#0F172A
classDef removed fill:#FEE2E2,stroke:#B91C1C,color:#0F172A
classDef unchanged fill:#F1F5F9,stroke:#475569,color:#0F172A
```

Prefix changed node and edge labels with their status in the user's language. Include the old and new values when safe. Keep dotted arrows for conditional evidence. Label removed connections explicitly as before-only. Never join historical and current edges into a single claimed live path. Use aligned before and after panels when requested or when combining paths would mislead.

Summarize likely implications and state what remains unknown. Changes describe declarations only. Do not predict Terraform replacements, actual deployment, reachability or costs. If both complete snapshots agree, report zero changes and omit the graph. For incomplete comparisons describe only confirmed differences and gaps. Honor inline-only requests without writing files. For Mermaid alone use `diagrams/architecture-diff.mmd` and give counts, legend and limitations in chat.
