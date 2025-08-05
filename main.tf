provider "azurerm" {
  features {}
}

module "infrastructure" {
  source                     = "./infrastructure"
  resource_group_name        = var.resource_group_name
  location                   = var.environment_location
  log_analytics_workspace_name = var.log_analytics_workspace_name
}

module "container_app_environment" {
  source                     = "./modules/container_app_environment"
  environment_name           = var.container_app_environment_name
  resource_group_name        = module.infrastructure.resource_group_name
  location                   = var.environment_location
  log_analytics_workspace_id = module.infrastructure.log_analytics_workspace_id
}

module "container_app" {
  source                     = "./modules/container_app"
  container_app_name          = var.container_app_name
  resource_group_name         = module.infrastructure.resource_group_name
  container_app_environment_id = module.container_app_environment.container_app_environment_id
  container_image             = var.container_image
  cpu                        = var.container_cpu
  memory                     = var.container_memory
  port                       = var.container_port
}

module "application_insights" {
  source                     = "./modules/application_insights"
  application_insights_name  = var.application_insights_name
  resource_group_name        = module.infrastructure.resource_group_name
  location                   = var.environment_location
  log_analytics_workspace_id = module.infrastructure.log_analytics_workspace_id
}
