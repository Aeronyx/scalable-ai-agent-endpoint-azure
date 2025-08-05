# Outputs for Azure Container App module

output "fqdn" {
  description = "The fully qualified domain name (FQDN) of the Container App endpoint."
  value       = azurerm_container_app.main.latest_revision_fqdn
}
