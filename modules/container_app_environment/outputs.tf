# Outputs for Container App Environment

output "container_app_environment_id" {
  description = "The ID of the Azure Container App Environment."
  value       = azurerm_container_app_environment.main.id
}
