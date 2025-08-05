# Infrastructure Module

This module provisions the foundational Azure infrastructure for the deployment, including:

- **Resource Group**: Logical container for all Azure resources in this environment.
- **Log Analytics Workspace**: Centralized workspace for monitoring, diagnostics, and log collection.

## Resources
- `azurerm_resource_group`
- `azurerm_log_analytics_workspace`

## Inputs
| Name                          | Description                                 | Type   |
|-------------------------------|---------------------------------------------|--------|
| resource_group_name           | Name of the Azure Resource Group            | string |
| location                      | Azure region for all resources              | string |
| log_analytics_workspace_name  | Name of the Log Analytics Workspace         | string |

## Outputs
| Name                        | Description                                 |
|-----------------------------|---------------------------------------------|
| resource_group_name         | The name of the created Resource Group      |
| log_analytics_workspace_id  | The ID of the Log Analytics Workspace       |

## Example Usage
```hcl
module "infrastructure" {
  source                        = "./infrastructure"
  resource_group_name           = "my-rg"
  location                      = "eastus"
  log_analytics_workspace_name  = "my-laworkspace"
}
```
