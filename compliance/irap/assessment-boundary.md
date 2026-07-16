# IRAP Assessment Boundary (Draft)

## In scope

- Azure Resource Group: `rg-contoso-web-prod`
- App Service Plan (`Microsoft.Web/serverfarms`)
- Web App (`Microsoft.Web/sites`) and auth configuration (`authsettingsV2`)
- Log Analytics Workspace
- Application Insights component
- Key Vault and RBAC assignments
- Diagnostic settings for monitored resources
- GitHub Actions deployment workflow and OIDC trust configuration

## Out of scope

- Corporate network perimeter controls external to Azure subscription
- Endpoint protection controls on developer workstations
- Enterprise SIEM/SOC response process outside this workload
- Third-party SaaS dependencies not directly managed in this repository

## Dependencies / layered assessment notes

- This workload relies on Microsoft-managed App Service platform controls.
- Customer is responsible for workload identity, access control, data classification, logging policy, and operational governance.
