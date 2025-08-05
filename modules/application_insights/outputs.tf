# Outputs for Application Insights module

output "instrumentation_key" {
  description = "Instrumentation Key for the Application Insights instance."
  value       = azurerm_application_insights.main.instrumentation_key
}

output "app_id" {
  description = "App ID of the Application Insights instance."
  value       = azurerm_application_insights.main.app_id
}
