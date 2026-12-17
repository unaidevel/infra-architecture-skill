# Three-tier storefront

Which subnets route to the Internet, and which ports connect the three tiers?

Read [network.tf](network.tf), [security.tf](security.tf) and [main.tf](main.tf) together. The AMI and certificate are external inputs. The example uses two zones and an application image that is expected to serve HTTP on port 8080.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill all examples/three-tier-architecture inline only
```

```text
/infra-architecture-skill all examples/three-tier-architecture inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Trace the keys `a` and `b` from subnet definitions to instance registration. The output exposes a database endpoint, but the code that connects to PostgreSQL is outside the fixture.
