# Internal orders API

How do HTTP requests reach Lambda, and what can we establish about PostgreSQL?

[The root](main.tf) registers a Lambda target for an internal Application Load Balancer. [The API module](api/main.tf) exposes its ARN. Subnet IDs, security groups, the execution role and the handler archive come from outside this fixture.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill data-flow examples/web-application inline only
```

```text
/infra-architecture-skill data-flow examples/web-application inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Compare the flow with the `security` view. Database ingress and an endpoint binding belong in the explanation even when there is no evidence of a query.
