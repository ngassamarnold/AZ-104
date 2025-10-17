# Deploy an Azure Storage Account using an ARM template

# Variables
$deploymentName = "DeployStorageARM"
$templateFile = "azuredeploy.json"
$resourceGroup = "TestARM"
$storageName = "disk" + (Get-Date -Format "yyyyMMddHHmmss")

# Paramètres du template
$deploymentParams = @{
    storageName = $storageName
    storageSKU  = "Premium_ZRS"
}

# Créer le groupe de ressources si nécessaire
if (-not (Get-AzResourceGroup -Name $resourceGroup -ErrorAction SilentlyContinue)) {
    New-AzResourceGroup -Name $resourceGroup -Location "Canada Central"
}

# Déploiement ARM
New-AzResourceGroupDeployment `
  -Name $deploymentName `
  -ResourceGroupName $resourceGroup `
  -TemplateFile $templateFile `
  -TemplateParameterObject $deploymentParams `
  -DeploymentDebugLogLevel "All"
