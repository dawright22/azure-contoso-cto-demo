# azure-contoso-cto-demo

IRAP-aligned uplift of `dawright22/contoso-azure` with security, governance, and evidence artifacts suitable for regulated delivery workflows.

## What this repository provides

- Hardened Bicep deployment for App Service, Key Vault, App Insights, and Log Analytics.
- App Service authentication (`authsettingsV2`) integrated with Microsoft Entra ID.
- Diagnostic settings wired to Log Analytics for core resources.
- Subscription/RG policy assignment template using built-in Azure Policy definitions.
- CI pipeline with Bicep compile + what-if gate before deployment.
- IRAP assessment artifacts: boundary, control matrix, evidence register, shared responsibility, risk treatment.

## Important compliance note

This repository is an **IRAP-ready baseline**, not an official IRAP certification outcome.  
Formal IRAP compliance requires an accredited IRAP assessor and a complete assessment report and control matrix package for the target environment.

## Repository structure

```
.
├── app/
│   ├── package.json
│   ├── package-lock.json
│   └── server.js
├── compliance/
│   └── irap/
│       ├── assessment-boundary.md
│       ├── control-matrix.csv
│       ├── evidence-register.md
│       ├── risk-treatment-plan.md
│       └── shared-responsibility-matrix.md
├── infra/
│   ├── main.bicep
│   ├── policy/
│   │   └── assignments.bicep
│   ├── policy-assessment.md
│   └── policy-recommendations.json
└── .github/workflows/deploy.yml
```

## Security baseline highlights

- `httpsOnly: true`, `minTlsVersion: '1.2'`, `ftpsState: 'Disabled'`
- Managed Identity enabled for the web app
- Key Vault with purge protection and RBAC authorization
- Log Analytics public query/ingestion disabled
- Authentication required for App Service
- Resource delete lock to reduce accidental deletion risk

## Required GitHub secrets

| Secret | Purpose |
|---|---|
| `AZURE_CLIENT_ID` | OIDC app registration client ID |
| `AZURE_TENANT_ID` | Entra tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Azure subscription ID |
| `WEBAPP_AAD_CLIENT_ID` | Entra app client ID used by App Service auth |

## Deployment model

1. Push to `main` triggers:
   - Bicep compile and what-if preflight
   - Policy assignment deployment
   - Infrastructure deployment
   - Application zip deployment and health check
2. Review generated outputs in Actions logs and Azure Portal.

## Least-privilege recommendation

Do not grant subscription-wide `Contributor` if unnecessary.  
Use a role scoped to the target resource group with only deployment actions required by this solution.

## Next hardening steps

- Replace temporary ingress CIDR in workflow with approved corporate egress ranges.
- Add private ingress pattern (Front Door + WAF or private endpoint + VNet integration).
- Add alert rules and action groups for production operations.
