# Azure Policy & Compliance Assessment (Updated Baseline)

Assessed files:
- `infra/main.bicep`
- `infra/policy/assignments.bicep`
- `.github/workflows/deploy.yml`

## Part 1 — Template Findings

### Implemented controls

1. App Service authentication configured (`authsettingsV2`).
2. Diagnostic settings configured for web app, key vault, and app service plan.
3. HTTPS/TLS/FTPS hardening configured in App Service.
4. Key Vault with RBAC, purge protection, and network ACL baseline.
5. Log Analytics public query/ingestion disabled.
6. Resource lock configured to reduce accidental deletion risk.

### Remaining gaps

1. Demo workflow currently deploys with `allowedInboundCidrs=["0.0.0.0/0"]` to keep CI health checks possible.
2. No private endpoint/VNet integration pattern yet.
3. Workflow actions are not SHA pinned.

## Part 2 — Policy Guardrails

Policy assignment template is included at:
- `infra/policy/assignments.bicep`

Built-in definitions covered:
- HTTPS required for App Service
- Latest TLS version for App Service
- App Service auth enabled
- App Service diagnostics enabled
- Required Environment tag
- Allowed locations

## Usage note

This is a deployment baseline for regulated environments and supports IRAP evidence preparation, but it does not replace a formal assessor-led IRAP report.
