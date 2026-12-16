# Invoice processing

Which events reach the worker, and where do repeatedly unsuccessful messages go?

[main.tf](main.tf) connects SNS, two SQS queues and an image-based Lambda. The event publisher and worker image are external. The subscription filters on an SNS message attribute.

## Try it

With the [skill installed](../../docs/installation.md), open the repository root and use one of the following prompts. This is a static documentation exercise. No deployment, initialization or AWS credentials are needed.

```text
$infra-architecture-skill data-flow examples/serverless inline only
```

```text
/infra-architecture-skill data-flow examples/serverless inline only
```

Compare your result with the [reference diagrams and evidence](expected.md). Compare the configured paths with the IAM grants. Removing the event source mapping in a scratch copy should remove the delivery path to Lambda, even though its role still has SQS permissions.
