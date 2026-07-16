# Risk Treatment Plan (Initial)

| Risk ID | Description | Likelihood | Impact | Treatment | Owner | Due |
|---|---|---|---|---|---|---|
| R-001 | Public ingress policy may be broader than required during demo phase | Medium | High | Restrict `allowedInboundCidrs` to approved corporate ranges before production | Platform Team | Before prod cutover |
| R-002 | No private endpoint architecture in baseline | Medium | High | Implement private ingress pattern and update policy controls | Cloud Architecture | Q3 |
| R-003 | Subscription-level policy conflicts may occur | Low | Medium | Validate in non-prod subscription and tune assignment scope | Governance Team | Next sprint |
| R-004 | IRAP evidence not yet signed off by accredited assessor | Medium | High | Engage IRAP assessor and complete formal assessment report | Security Compliance | Planned assessment window |
