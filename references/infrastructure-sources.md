# Infrastructure sources beyond Terraform

Identify formats by declarations as well as filenames. Use local YAML and JSON as data. Do not invoke templating tools, evaluate executable configuration, follow remote references or read secret bodies. Preserve file, document index, object path or line range.

## CloudFormation and SAM

- Identify templates by `Resources` with typed resources. Use stack context plus logical ID. Record parameters, conditions, mappings and outputs that affect placement or linkage.
- Trace `Ref`, `Fn::GetAtt`, `Fn::Sub` and their short forms. Resolve known substitutions in context. Record `DependsOn` as ordering. Keep unresolved conditional alternatives labeled.
- Follow local nested templates when available. Model cross-stack imports as external contracts until a matching export is established. Treat transforms, macros and generated SAM resources as unresolved unless their expansions are supplied.
- Example: a subnet's `VpcId: !Ref Network` supports membership. A function's `DependsOn: Database` alone cannot justify a database connection.

## Kubernetes

- Split multi-document YAML and `List.items`. Key objects by known cluster, namespace, kind and name. Keep a missing namespace unresolved when deployment context could set it.
- Join Ingress hosts, paths and backends to Services and ports. Match a Service's selector to workload **pod template labels** in the same scope. Check `targetPort` against declared ports. A selectorless Service requires explicit endpoint evidence.
- Keep desired replicas separate from running pods. Map ConfigMap, Secret and volume references by name only. Track service accounts, role bindings and NetworkPolicies where declared. Do not infer enforcement by a particular controller.
- Example: an Ingress backend named `api` can target a Service named `api`. A Deployment also named `api` is linked only if selection or endpoint evidence exists.

## Helm

- Identify local charts via `Chart.yaml`, templates and safe non-secret values. Scope by chart and release when known. Prefer supplied rendered manifests when explicitly part of the target.
- Resolve simple known substitutions. Preserve conditions, loops, helpers and external chart dependencies as uncertain when evaluation is required. Never claim rendered names from ambiguous template expressions.
- Avoid counting the chart and its rendered workloads twice. Explain which artifact represents the selected configuration.

## Docker Compose

- Inspect `compose.yaml`, `docker-compose.yml` and related files for service, network, volume and port definitions. Respect explicitly selected overlays or profiles. Without known merge order, describe alternatives separately.
- Group services by declared network. Distinguish host publication from container-only ports. A shared network indicates possible connectivity. `depends_on` expresses startup dependencies.
- For a service URL, retain only the safe peer name and protocol or port when unambiguous. Never emit raw environment values, env files or embedded credentials.

## Serverless Framework

- Read declarative `serverless.yml` or JSON. Identify service, stage, provider, functions, events and embedded CloudFormation resources.
- Map HTTP routes, queues, schedules, streams and subscriptions to handlers. Distinguish event invocation from permission to publish or invoke.
- Keep deployment-time variables, plugins, remote lookups and executable configuration opaque. Do not expand generated IAM or gateway resources by assumption.

## Mixed projects

Join sources through an explicit contract such as a resource output consumed as a deployment parameter or a declared endpoint binding. Give independent systems separate boundaries. If evidence cannot establish whether a manifest targets a cluster, list both with an unresolved link instead of merging them.
