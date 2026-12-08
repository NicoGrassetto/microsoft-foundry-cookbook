@export()
type ModelDeployment = {
  deploymentName: string
  modelFormat: string
  modelName: string
  modelVersion: string
  @minValue(1)
  capacity: int
}

param accountName string
param modelDeployments ModelDeployment[]
param modelRouter ModelDeployment
param skuName string
param versionUpgradeOption string
param routerMode string

resource account 'Microsoft.CognitiveServices/accounts@2026-03-01' existing = {
  name: accountName
}

// The service can reject concurrent model deployments to the same account.
@batchSize(1)
resource deployments 'Microsoft.CognitiveServices/accounts/deployments@2026-03-01' = [for model in modelDeployments: {
  parent: account
  name: model.deploymentName
  sku: {
    name: skuName
    capacity: model.capacity
  }
  properties: {
    model: {
      format: model.modelFormat
      name: model.modelName
      version: model.modelVersion
    }
    versionUpgradeOption: versionUpgradeOption
  }
}]

resource router 'Microsoft.CognitiveServices/accounts/deployments@2026-03-01' = {
  parent: account
  name: modelRouter.deploymentName
  sku: {
    name: skuName
    capacity: modelRouter.capacity
  }
  properties: {
    model: {
      format: modelRouter.modelFormat
      name: modelRouter.modelName
      version: modelRouter.modelVersion
    }
    versionUpgradeOption: versionUpgradeOption
    routing: {
      mode: routerMode
    }
  }
  dependsOn: [
    deployments
  ]
}
