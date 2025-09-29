param appName string

module appService 'modules/appservice-demoapi.bicep' = {
  name: 'deployAppService'
  params: {
    appName: appName
  }
}

