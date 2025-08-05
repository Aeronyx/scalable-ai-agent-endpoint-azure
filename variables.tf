# Root variables for orchestration

variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

variable "environment_location" {
  description = "Azure region for all resources."
  type        = string
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace."
  type        = string
}

variable "container_app_environment_name" {
  description = "Name for the Container App Environment."
  type        = string
}

variable "container_app_name" {
  description = "Name of the Container App (AI Agent Endpoint)."
  type        = string
}

variable "container_image" {
  description = "Container image to deploy (e.g., myrepo/agent:latest)."
  type        = string
}

variable "container_cpu" {
  description = "CPU units for the container (e.g., 0.5, 1)."
  type        = number
  default     = 0.5
}

variable "container_memory" {
  description = "Memory in GB for the container (e.g., 1, 2)."
  type        = number
  default     = 1
}

variable "container_port" {
  description = "Port the container listens on."
  type        = number
  default     = 8080
}

variable "application_insights_name" {
  description = "Name for Application Insights instance (set to null to disable)."
  type        = string
  default     = null
}
