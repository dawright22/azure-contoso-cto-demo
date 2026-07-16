# Deployment Guide (IRAP-ready baseline)

## 1. Prepare identity and permissions

Use OIDC federation for GitHub Actions and grant role assignment at **resource-group scope**.

```bash
az ad app create --display-name "azure-contoso-cto-demo-deploy"
az ad sp create --id <APP_ID>
```

Grant only required scope:

```bash
az role assignment create \
  --assignee <APP_ID> \
  --role Contributor \
  --scope /subscriptions/<SUB_ID>/resourceGroups/rg-contoso-web-prod
```

## 2. Configure repository secrets

- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`
- `WEBAPP_AAD_CLIENT_ID`

## 3. Deploy via GitHub Actions

Push to `main`:

```bash
git push origin main
```

The workflow performs:
1. Bicep compile
2. What-if preflight
3. Policy assignment deployment
4. Infrastructure deployment
5. Application deployment
6. Health check (`/healthz`)

## 4. Validate baseline controls

```bash
az resource list -g rg-contoso-web-prod -o table
az webapp show -g rg-contoso-web-prod -n <webapp-name> --query "{httpsOnly:httpsOnly,identity:identity.type}"
az monitor diagnostic-settings list --resource <webapp-resource-id>
```

## 5. IRAP evidence pack

Review and update:

- `compliance/irap/assessment-boundary.md`
- `compliance/irap/control-matrix.csv`
- `compliance/irap/evidence-register.md`
- `compliance/irap/shared-responsibility-matrix.md`
- `compliance/irap/risk-treatment-plan.md`

## 6. Production tightening checklist

- Replace permissive demo ingress with approved CIDRs.
- Add private ingress and WAF.
- Add SIEM integration and alert runbooks.
- Complete assessor-led IRAP report and controls matrix.
