# Application Insights Terraform Module

This module deploys an **Azure Application Insights** instance for enhanced monitoring, optionally linked to a Log Analytics Workspace for deep application-level observability.

## Features
- Creates an Application Insights resource of type `web`.
- Links to an existing Log Analytics Workspace for advanced analytics.
- Exposes instrumentation key and App ID as outputs for integration.

## Usage
```hcl
module "application_insights" {
  source                        = "./modules/application_insights"
  application_insights_name     = "my-appinsights"
  resource_group_name           = var.resource_group_name
  location                      = var.location
  log_analytics_workspace_id    = module.infrastructure.log_analytics_workspace_id
}
```

## Inputs
| Name                        | Description                                               | Type   |
|-----------------------------|-----------------------------------------------------------|--------|
| application_insights_name   | The name of the Application Insights instance             | string |
| resource_group_name         | The name of the resource group                            | string |
| location                    | Azure region for deployment                               | string |
| log_analytics_workspace_id  | The ID of the Log Analytics Workspace to link             | string |

## Outputs
| Name                | Description                                 |
|---------------------|---------------------------------------------|
| instrumentation_key | Instrumentation Key for the instance        |
| app_id              | App ID of the Application Insights instance |

## Reference
- [Terraform azurerm_application_insights documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/application_insights)
