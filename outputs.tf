output "container_app_endpoint" {
  description = "The public endpoint (FQDN) of the deployed AI agent container app."
  value       = module.container_app.fqdn
}

output "application_insights_instrumentation_key" {
  description = "Instrumentation key for Application Insights (if enabled)."
  value       = module.application_insights.instrumentation_key
}

output "application_insights_app_id" {
  description = "App ID for Application Insights (if enabled)."
  value       = module.application_insights.app_id
}
