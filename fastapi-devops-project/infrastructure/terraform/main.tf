provider "azurerm" {
  features {}
  subscription_id = "20e5c0e7-b6fe-49be-8064-93b2180836d6"
}


resource "azurerm_resource_group" "rg" {
  name     = "fastapi-rg"
  location = "eastus"
}

resource "azurerm_container_registry" "acrs" {
  name                = "fastapiacrs"
  resource_group_name = azurerm_resource_group.rg.name
  location            = "eastus"
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "fastapi-aks"
  location            = "eastus"
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "fastapi-aks"

  default_node_pool {
    name       = "default"
    node_count = 2
    vm_size    = "Standard_D2s_v3"
  }

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.acrs.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.aks.identity[0].principal_id
}