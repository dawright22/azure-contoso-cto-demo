# Evidence Register (Draft)

| Evidence ID | Artifact | Source | Control Link | Status |
|---|---|---|---|---|
| EV-001 | Bicep template with enforced TLS/HTTPS | `infra/main.bicep` | SC-01 | Collected |
| EV-002 | App authentication configuration | `infra/main.bicep` (`authsettingsV2`) | AC-01 | Collected |
| EV-003 | Key Vault RBAC and purge protection | `infra/main.bicep` | SC-03 | Collected |
| EV-004 | Diagnostic settings routing to Log Analytics | `infra/main.bicep` | AU-01 | Collected |
| EV-005 | Policy assignments template | `infra/policy/assignments.bicep` | CM-01 | Collected |
| EV-006 | CI workflow showing preflight what-if | `.github/workflows/deploy.yml` | CM-01 | Collected |
| EV-007 | Runtime validation output | Azure CLI commands from deployment guide | AU-01, SC-01 | Pending |

## Gaps to close before formal assessment

1. Export live configuration evidence after deployment (`az` output, portal snapshots).
2. Add assessor-reviewed test evidence for auth flows and denied access behavior.
3. Document any control deviations and approved risk acceptance decisions.
