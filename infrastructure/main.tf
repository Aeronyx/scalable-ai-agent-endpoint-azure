# Main resources for foundational Azure infrastructure
# Resource Group and Log Analytics Workspace

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  # Logical container for all Azure resources in this deployment
}

resource "azurerm_log_analytics_workspace" "main" {
  name                = var.log_analytics_workspace_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  # Centralized workspace for monitoring and diagnostics
}
