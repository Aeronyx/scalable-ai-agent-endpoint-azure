# Outputs for foundational infrastructure

output "resource_group_name" {
  description = "The name of the created Azure Resource Group."
  value       = azurerm_resource_group.main.name
}

output "log_analytics_workspace_id" {
  description = "The ID of the created Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.main.id
}
