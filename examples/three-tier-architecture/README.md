# Three-tier storefront

Which subnets route to the Internet, and which ports connect the three tiers?

Read [network.tf](network.tf), [security.tf](security.tf) and [main.tf](main.tf) together. The AMI and certificate are external inputs. The example uses two zones and an application image that is expected to serve HTTP on port 8080.

## Try it

With the [skill installed](../../docs/installation.md), open the repository root and use one of the following prompts. This is a static documentation exercise. No deployment, initialization or AWS credentials are needed.

```text
$infra-architecture-skill all examples/three-tier-architecture inline only
```

```text
/infra-architecture-skill all examples/three-tier-architecture inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Trace the keys `a` and `b` from subnet definitions to instance registration. The output exposes a database endpoint, but the code that connects to PostgreSQL is outside the fixture.
