# Shared Responsibility Matrix (Draft)

| Control Area | Microsoft (Platform) | Customer (This Repo / Tenant) |
|---|---|---|
| Physical security | Datacenter and hardware protection | N/A |
| App Service host patching | OS and platform patching for managed service | Validate platform baselines and service configuration |
| Identity and access | Entra control plane services | Configure app auth, RBAC, least privilege |
| Network security | Backbone and service infrastructure | Configure app ingress restrictions, private access strategy |
| Secrets and keys | Managed Key Vault service operation | Define vault policy/RBAC, secret lifecycle, app secret usage |
| Logging service availability | Log Analytics service uptime | Configure diagnostic settings, retention, review process |
| Compliance reporting | Platform attestations | IRAP report package, control matrix, evidence quality |
