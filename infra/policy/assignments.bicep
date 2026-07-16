targetScope = 'subscription'

@description('Resource group name containing the workload.')
param targetResourceGroupName string = 'rg-contoso-web-prod'

resource httpsOnlyPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-appservice-https-only'
  properties: {
    displayName: 'App Service apps should only be accessible over HTTPS'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/a4af4a39-4135-47fb-b175-47fbdf85311d'
  }
}

resource tlsPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-appservice-min-tls'
  properties: {
    displayName: 'App Service apps should use the latest TLS version'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/f0e6e85b-9b9f-4a4b-b67b-f730d42f1b0b'
  }
}

resource authPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-appservice-auth-enabled'
  properties: {
    displayName: 'App Service apps should have authentication enabled'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/95bccee9-a7f8-4bec-9ee9-62c3473701fc'
  }
}

resource diagnosticsPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-appservice-diagnostics-enabled'
  properties: {
    displayName: 'App Service apps should have resource logs enabled'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/91a78b24-f231-4a8a-8da9-02c35b2b6510'
  }
}

resource requiredTagPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-required-tag-environment'
  properties: {
    displayName: 'Require Environment tag on resources'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99'
    parameters: {
      tagName: {
        value: 'Environment'
      }
    }
  }
}

resource allowedLocationsPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'pa-allowed-locations'
  properties: {
    displayName: 'Restrict resources to approved regions'
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c'
    parameters: {
      listOfAllowedLocations: {
        value: [
          'eastus'
          'australiaeast'
        ]
      }
    }
  }
}

output policyAssignmentScope string = subscription().id
output targetResourceGroup string = targetResourceGroupName
