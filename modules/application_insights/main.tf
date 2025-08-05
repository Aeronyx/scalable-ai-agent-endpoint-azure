# Azure Application Insights for Enhanced Monitoring
# This resource creates an Application Insights instance linked to a Log Analytics Workspace for deep application-level monitoring.

resource "azurerm_application_insights" "main" {
  name                = var.application_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = var.log_analytics_workspace_id
}
