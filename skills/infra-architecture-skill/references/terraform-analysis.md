# Static Terraform analysis

Analyze `.tf` and `.tf.json` files, including compatible OpenTofu syntax. Describe the declared configuration and flag anything that requires a plan, state or runtime data to verify.

## Identify what is being described

- Treat all applicable files in one directory as a module. A subdirectory is a separate module. Read resource files regardless of filename. Distinguish application roots, reusable definitions, examples and bootstrap infrastructure.
- Identify roots from the requested path, module calls, and visible environment or pipeline configuration. Never collapse matching names across roots. A folder name alone is weak evidence of a cloud account.
- For a selected root, follow local `source` paths relative to their callers inside the authorized project. Keep the call path and definition location separately. Two callers of one directory create separate contexts. Track the active recursion path to stop cycles.
- For registry, Git or unavailable sources record the module boundary, source without credentials, version if safe, visible inputs and referenced outputs. Do not fetch code, infer internals from a module name or traverse caches.
- In a standalone module view label the subject as a definition. Describe expected input contracts and outputs. Do not claim a deployed environment or count hypothetical calls.

## Build a symbol table per context

| Construct | Retain |
|---|---|
| `resource` | Type, local label, instance identity, provider binding, selected properties, source |
| `data` | Lookup identity and selector purpose. Treat results as external or unknown |
| `module` | Call address, safe source, bindings, conditions, inputs and consumed outputs |
| `variable` and `locals` | Safe defaults, input bindings and expression dependencies |
| `output` | Expression, sensitivity and consumers, including parent references |
| `terraform` and `provider` | Requirements, aliases, backend type and known deployment scope |
| `moved`, `removed` and `import` | Management intent only. Do not add a resource for the instruction itself |

Resolve a child input from its caller, then its declared default where applicable. A root default is an assumption when run-time values may override it. Use safe values explicitly supplied with the request. Do not search environment files or variable stores for credentials. Keep a value unknown if precedence, overrides or null handling are unclear.

Trace provider bindings from each block through the caller's `providers` map. Resolve default inheritance where applicable. An alias named `west` establishes neither an account nor a region. A child may use local name `aws` even when its caller supplies `aws.replica`. Use an explicit resource region when supported. Distinguish provider requirements from configurations.

## Expand identities conservatively

Identify an instance by root and full module-qualified address, including every public key or index. For example, `prod / module.site["eu"].aws_subnet.app[0]`. Replace private keys with opaque local labels before emitting anything.

| Input | Inventory rule |
|---|---|
| No repetition | One declared instance |
| `count = 0` | One disabled declaration, zero active instances |
| `count = var.enabled ? 1 : 0` | If undecidable record 0–1, with the condition |
| Known `count = n` | Enumerate indices 0 through n−1 |
| Known `for_each` map keys | One instance per key even when the values are unknown |
| `toset` of known strings | Deduplicate keys. Never infer numeric ordering |
| Unknown keys, filters or counts | One symbolic declaration with unresolved multiplicity, outside confirmed totals |
| `dynamic` blocks | Nested properties of the parent. Count independent rule resources separately |

Apply repetition to module calls as well. If a parent count is unknown, explain its children's per-call shape without multiplying into a total. A shared definition is never an extra instance.

## Resolve edges

1. Walk actual expression references, including interpolations, comprehensions, splats, conditionals and nested blocks. Ignore comments, coincidental names and strings without an evidenced binding.
2. Follow local expressions, module inputs and outputs until reaching a resource, lookup or unresolved boundary. Retain the intermediate fields and locations. Use a visited set per traversal to stop recursion.
3. For `try`, an unknown value is not an evaluation error. For conditional branches, retain the guard if unresolved. For `merge`, later known keys override earlier ones. Avoid evaluating unknown functions or running templates.
4. Distinguish `depends_on` and implicit references from domain relationships. In a dependency view, consumer points to prerequisite. In a flow view use the direction established by the actual integration.
5. Associate auxiliary objects by references first. Use literal IDs only when unique and scoped to the same context. If multiple matches remain, leave the endpoint unresolved.
6. Mark provisioners and user-data scripts as external configuration steps when relevant. Their presence does not demonstrate successful execution.

Example trace for a derived subnet dependency:

```text
module.api.var.subnet_id
  <- module.network.private_ids["a"]
  <- module.network.output.private_ids
  <- module.network.aws_subnet.private["a"].id
```

Report the trace as evidence for placement. It provides no information about ports, routing or traffic volume.

## Reconcile before drawing

Count resolved managed instances, disabled declarations, unresolved declarations, data lookups and opaque modules separately. Check the reverse index of consumers for missing bindings. Use exact source ranges where available. For JSON record the object path as well. Never substitute estimated line numbers.
