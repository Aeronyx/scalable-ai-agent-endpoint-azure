# Variables for Application Insights module

variable "application_insights_name" {
  description = "The name of the Application Insights instance."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create Application Insights."
  type        = string
}

variable "location" {
  description = "The Azure region where Application Insights will be deployed."
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace to link with Application Insights."
  type        = string
}
