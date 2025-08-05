# Variables for Azure Container App module

variable "container_app_name" {
  description = "Name of the Azure Container App."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which to create the Container App."
  type        = string
}

variable "container_app_environment_id" {
  description = "The ID of the Azure Container App Environment to deploy into."
  type        = string
}

variable "container_image" {
  description = "The container image to deploy (e.g., myrepo/ai-agent:latest)."
  type        = string
}

variable "cpu" {
  description = "CPU limit for the container (in vCPU, e.g., 0.5, 1.0)."
  type        = number
  default     = 0.5
}

variable "memory" {
  description = "Memory limit for the container (in GiB, e.g., 1.0, 2.0)."
  type        = number
  default     = 1.0
}

variable "port" {
  description = "The port the container listens on for HTTP traffic."
  type        = number
  default     = 8080
}
