// Déployer un Storage Account Azure avec Bicep

@description('Nom du Storage Account à créer')
@minLength(3)
@maxLength(24)
param storageName string

resource storageAccount 'Microsoft.Storage/storageAccounts@2024-01-01' = {
  name: storageName
  location: resourceGroup().location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
  tags: {
    displayName: storageName
  }
}

// Pas de outputs ici, mais tu peux ajouter si nécessaire
output storageAccountName string = storageAccount.name
