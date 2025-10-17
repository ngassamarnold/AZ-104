# Deploy an Azure Storage Account using an ARM template

$deploymentName = "DeployStorageARM"
$templateFile = "azuredeploy.json"
$resourceGroup = "TestARM"
$storageName = "testarm" + (Get-Date -Format "yyyyMMddHHmmss")


New-AzResourceGroupDeployment `
  -Name $deploymentName `
  -ResourceGroupName $resourceGroup `
  -TemplateFile $templateFile `
  -storageName $storageName
