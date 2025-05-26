param appName string

resource appServicePlan 'Microsoft.Web/serverfarms@2022-03-01' = {
  name: '${appName}-asp'
  location: 'francecentral'
  sku: {
    name: 'P0V3'
    tier: 'PremiumV3'
  }
  kind: 'app'
  properties: {
    reserved: false
  }
}

resource appService 'Microsoft.Web/sites@2022-03-01' = {
  name: appName
  location: 'francecentral'
  kind: 'app'
  properties: {
    serverFarmId: appServicePlan.id
    siteConfig: {
      connectionStrings: [
        {
          name: 'DefaultConnection'
          connectionString: 'TestCSProd'
          type: 'Custom'
        }
      ]
    }
  }
  dependsOn: [
    appServicePlan
  ]
}
