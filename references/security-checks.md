# Evidence-based security views

Keep the trust map separate from an assertion about effective access. Review only the requested scope. Use [AWS mapping](aws-resource-mapping.md) for connections between control objects and their targets.

## Draw the controls

- **Trust.** Map who may assume a role. Preserve principal type, allowed action and material conditions. A service principal is not the application itself.
- **Authorization.** Link identity, attached policies and resource. Separate Allow and Deny, wildcard actions, resource scope and conditions. Boundaries, organization policies, session policies and resource policies may change the result.
- **Network.** Identify the source, destination group or interface, direction, protocol, port range and IPv4 or IPv6 scope. Keep a group-level rule at the group if no workload association is known.
- **Secrets and encryption.** Map references to a key, credential store or secret object. Retain safe control names only. Omit payloads, tokens, private URLs, connection strings and sensitive keys, including from labels and links.

## Evaluate cautiously

| Signal | Correlate before concluding |
|---|---|
| `0.0.0.0/0` or `::/0` ingress | Protocol, port, listener, association, public addressing, route, ACLs and intended audience |
| Broad IAM grant | Effect, conditions, resource, role trust, explicit denies and policies outside the visible scope |
| Possible public bucket | Bucket policy, ACL, ownership and account or bucket public-access controls |
| Encryption configuration absent | Separate configuration resources, defaults and required key type. Report missing evidence rather than claiming plaintext |
| Credential-like literal | Field name and safe source location only. Suppress the value and recommend verification and rotation if exposure is confirmed |
| Secret from a lookup | Consider whether Terraform could persist the value. `sensitive` can mask display while the state still contains the value |
| Missing outbound path | Required destination and routes, endpoints, proxies and IP family. A private subnet can be intentionally isolated |

Keep raw private values out of the working inventory. Omit any identifier or path containing sensitive content, using a local alias and safe location instead. Do not copy secret-bearing lines into the evidence.

For each material finding report control, resource, safe location, observed condition, potential impact, confidence, justified priority, verification and possible mitigation. Use "needs verification" when controls are external. Distinguish high confidence in a declaration from uncertainty about exploitability. If no findings are supported, summarize the reviewed controls and gaps without certifying compliance.
