param accountName string
param projectName string
param projectPrincipalId string
param callerObjectId string
param location string
param logAnalyticsWorkspaceName string
param applicationInsightsName string
param connectionName string

@allowed([
  'ProjectManagedIdentity'
  'ApiKey'
])
param authType string

@minValue(30)
@maxValue(730)
param retentionInDays int

@minValue(-1)
param dailyQuotaGb int

param isSharedToAll bool
param grantCallerMonitoringRoles bool

var useEntraAuth = authType == 'ProjectManagedIdentity'

var monitoringMetricsPublisherRoleId = '3913510d-42f4-4e42-8a64-420c390055eb'
var appInsightsReaderRoleIds = [
  '73c42c96-874c-492b-b04d-ab87d138a893' // Log Analytics Reader
  'dbc9c667-e97f-4491-aee6-90b9cf960190' // Privileged Monitoring Data Reader
]

resource account 'Microsoft.CognitiveServices/accounts@2026-03-01' existing = {
  name: accountName
}

resource project 'Microsoft.CognitiveServices/accounts/projects@2026-03-01' existing = {
  parent: account
  name: projectName
}

resource logAnalyticsWorkspace 'Microsoft.OperationalInsights/workspaces@2025-02-01' = {
  name: logAnalyticsWorkspaceName
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: retentionInDays
    workspaceCapping: {
      dailyQuotaGb: dailyQuotaGb
    }
    features: {
      enableLogAccessUsingOnlyResourcePermissions: true
    }
    publicNetworkAccessForIngestion: 'Enabled'
    publicNetworkAccessForQuery: 'Enabled'
  }
}

resource applicationInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: applicationInsightsName
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logAnalyticsWorkspace.id
    DisableLocalAuth: useEntraAuth
    publicNetworkAccessForIngestion: 'Enabled'
    publicNetworkAccessForQuery: 'Enabled'
  }
}

// Entra-authenticated trace ingestion requires Monitoring Metrics Publisher on Application Insights.
resource projectMetricsPublisherRole 'Microsoft.Authorization/roleAssignments@2022-04-01' = if (useEntraAuth) {
  scope: applicationInsights
  name: guid(applicationInsights.id, projectPrincipalId, monitoringMetricsPublisherRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', monitoringMetricsPublisherRoleId)
    principalId: projectPrincipalId
    principalType: 'ServicePrincipal'
  }
}

resource projectReaderRoles 'Microsoft.Authorization/roleAssignments@2022-04-01' = [for roleId in appInsightsReaderRoleIds: {
  scope: applicationInsights
  name: guid(applicationInsights.id, projectPrincipalId, roleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', roleId)
    principalId: projectPrincipalId
    principalType: 'ServicePrincipal'
  }
}]

resource callerMetricsPublisherRole 'Microsoft.Authorization/roleAssignments@2022-04-01' = if (grantCallerMonitoringRoles && useEntraAuth) {
  scope: applicationInsights
  name: guid(applicationInsights.id, callerObjectId, monitoringMetricsPublisherRoleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', monitoringMetricsPublisherRoleId)
    principalId: callerObjectId
    principalType: 'User'
  }
}

resource callerReaderRoles 'Microsoft.Authorization/roleAssignments@2022-04-01' = [for roleId in appInsightsReaderRoleIds: if (grantCallerMonitoringRoles) {
  scope: applicationInsights
  name: guid(applicationInsights.id, callerObjectId, roleId)
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', roleId)
    principalId: callerObjectId
    principalType: 'User'
  }
}]

// Foundry allows one AppInsights connection per project.
// ProjectManagedIdentity passes the connection string in metadata instead of credentials.key.
resource projectConnection 'Microsoft.CognitiveServices/accounts/projects/connections@2026-03-01' = {
  parent: project
  name: connectionName
  properties: union({
    category: 'AppInsights'
    target: applicationInsights.id
    authType: authType
    isSharedToAll: isSharedToAll
    metadata: {
      ApiType: 'Azure'
      ResourceId: applicationInsights.id
      ApplicationInsightsConnectionString: applicationInsights.properties.ConnectionString
    }
  }, useEntraAuth ? {} : {
    credentials: {
      key: applicationInsights.properties.ConnectionString
    }
  })
  dependsOn: [
    projectMetricsPublisherRole
  ]
}

output logAnalyticsWorkspaceName string = logAnalyticsWorkspace.name
output logAnalyticsWorkspaceId string = logAnalyticsWorkspace.id
output applicationInsightsName string = applicationInsights.name
output applicationInsightsId string = applicationInsights.id
output connectionName string = projectConnection.name
output connectionString string = applicationInsights.properties.ConnectionString
