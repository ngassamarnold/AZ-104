$resourceGroup = "TestARM"
$storageName = "testarm" + (Get-Date -Format "yyyyMMddHHmmss")

az deployment group create `
  --resource-group $resourceGroup `
  --template-file .\azuredepoy.bicep `
  --parameters storageName=$storageName
