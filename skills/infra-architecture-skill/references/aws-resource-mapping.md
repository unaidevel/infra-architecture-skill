# AWS architecture mapping

Resolve the effective provider, account and region before joining AWS objects. Preserve Terraform addresses or CloudFormation logical IDs. For service types outside this map, keep the declared type and only relationships justified by its fields.

## Network and placement

| Evidence | What to draw |
|---|---|
| `aws_vpc`, secondary CIDR associations | VPC boundary and declared address space. A lookup is an external boundary |
| `aws_subnet.vpc_id`, availability zone and CIDR | Subnet inside that VPC, with a zone only when resolvable |
| `aws_route_table_association` | Subnet to the associated route table. Otherwise check the main table when known |
| Inline routes or `aws_route` | Table to next hop with destination prefix and address family |
| `aws_internet_gateway`, `aws_nat_gateway`, egress-only gateways | VPC attachment or subnet placement. NAT routes describe outbound connectivity |
| VPC endpoint, peering or transit attachment | Specific endpoints and attached networks. Identify missing routes separately |
| `aws_network_acl`, associations and rules | Subnet filter, ordered allow/deny and direction. Include return path where relevant |
| `aws_security_group`, inline rules, standalone old and new SG rules | Group membership, rule direction, permitted peer, protocol and ports |

A subnet name or public-IP setting alone cannot establish a public route. For Internet reachability trace the effective route, Internet-facing endpoint or public addressing, group membership, filters and target. Keep IPv4 and IPv6 distinct. A rule referencing a security group describes eligible interfaces, not an observed connection.

## Compute and request paths

- **EC2.** Follow subnet, network interface, security groups and instance profile. A launch template defines configuration. An Auto Scaling group supplies capacity and placements. Show minimum, desired and maximum as configuration, never a count of running instances.
- **Load balancing.** Follow `aws_lb` through `aws_lb_listener` and optional listener rules. Distinguish forward, redirect and fixed response actions. Resolve forwarding to a target group, then explicit `aws_lb_target_group_attachment` or an association from an Auto Scaling group or ECS service. Keep health checks separate from user requests.
- **ECS.** Join cluster, service, task definition, container and port mappings. Trace `network_configuration` and `load_balancer` bindings. Distinguish task execution and application roles.
- **EKS.** Show cluster VPC configuration, node groups and declared identities. Join Kubernetes manifests only with a documented target cluster. A shared service name is insufficient.
- **API Gateway and Lambda.** Match route or method to integration and target URI. An invoke permission is an authorization edge. A configured trigger or integration supplies the flow.
- **Events.** Match SNS subscriptions, SQS queue bindings, Lambda event source mappings and EventBridge rule targets. Show message direction, distinguishing polling from push delivery when evidenced. Include dead-letter destinations only when configured.

## Data and identity

| Family | Evidence and limits |
|---|---|
| RDS and Aurora | Join instances, clusters, DB subnet groups, security groups and replicas. A subnet group spanning zones establishes possible placements |
| S3 | Join bucket, policy, public-access block, encryption, versioning and event notifications by bucket reference |
| DynamoDB, ElastiCache and EFS | Show explicit replicas, subnet groups, mount targets and access policies. Use application configuration to establish a consumer |
| IAM | Resolve trust policy, role, profile, attached policies, inline statements and resource policies. Preserve conditions and effect |
| Secrets Manager, Parameter Store and KMS | Show safe resource references and grants. Omit secret payloads, private keys, policy variables with private values and connection strings |

For CloudFormation, apply the same meaning to equivalent `AWS::*` resources using their declared properties. Keep auxiliary resource rows in the detailed inventory even if an overview folds them into a single service.

## Example of evidence strength

A forwarded listener, target attachment and matching instance identify a configured request path. A database endpoint passed to that instance establishes a configuration dependency. A database rule accepting the instance's group adds a permission. Neither proves successful queries. Draw the three facts in their relevant views and say what requires runtime verification.
