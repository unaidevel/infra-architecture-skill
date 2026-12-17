# Invoice processing

Which events reach the worker, and where do repeatedly unsuccessful messages go?

[main.tf](main.tf) connects SNS, two SQS queues and an image-based Lambda. The event publisher and worker image are external. The subscription filters on an SNS message attribute.

## Try it

Open the repository root with the [skill installed](../../docs/installation.md). No deployment, initialization or AWS credentials are needed. The prompts below use the standalone skill. For a marketplace install, add `infra-architecture:` immediately after `$` or `/` as shown in the [prompt guide](../../docs/installation.md#verify-discovery).

```text
$infra-architecture-skill data-flow examples/serverless inline only
```

```text
/infra-architecture-skill data-flow examples/serverless inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Compare the configured paths with the IAM grants. Removing the event source mapping in a scratch copy should remove the delivery path to Lambda, even though its role still has SQS permissions.
