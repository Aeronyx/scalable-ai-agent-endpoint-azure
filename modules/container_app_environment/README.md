# Azure Container App Environment Terraform Module

This module provisions an Azure Container App Environment, which acts as the hosting environment for Azure Container Apps and integrates with Azure Log Analytics for monitoring.

## Usage

```hcl
module "container_app_environment" {
  source                     = "./modules/container_app_environment"
  environment_name           = "my-cae"
  resource_group_name        = module.infrastructure.resource_group_name
  location                   = var.location
  log_analytics_workspace_id = module.infrastructure.log_analytics_workspace_id
}
```

## Inputs
| Name                      | Description                                              | Type   |
|---------------------------|----------------------------------------------------------|--------|
| environment_name          | The name of the Container App Environment                | string |
| resource_group_name       | The name of the resource group                           | string |
| location                  | The Azure region                                         | string |
| log_analytics_workspace_id| The ID of the Log Analytics Workspace for monitoring      | string |

## Outputs
| Name                          | Description                              |
|-------------------------------|------------------------------------------|
| container_app_environment_id  | The ID of the Container App Environment  |

## Reference
- [azurerm_container_app_environment](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/container_app_environment)
