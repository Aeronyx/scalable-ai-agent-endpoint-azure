# Azure Container App Module

This module deploys an Azure Container App to run an AI agent endpoint with public HTTPS access and autoscaling based on HTTP request volume.

## Features
- Deploys a containerized AI agent to Azure Container Apps
- Publicly exposes an HTTP endpoint via HTTPS
- Autoscaling using KEDA based on concurrent HTTP requests
- Configurable CPU, memory, port, and container image
- Simple single-revision deployment

## Usage
```hcl
module "container_app" {
  source                        = "./modules/container_app"
  container_app_name            = "my-ai-agent-app"
  resource_group_name           = module.infrastructure.resource_group_name
  container_app_environment_id  = module.container_app_environment.id
  container_image               = "myrepo/ai-agent:latest"
  cpu                           = 0.5
  memory                        = 1.0
  port                          = 8080
}
```

## Inputs
| Name                        | Description                                             | Type   | Default |
|-----------------------------|---------------------------------------------------------|--------|---------|
| container_app_name          | Name of the Azure Container App                         | string | n/a     |
| resource_group_name         | Name of the resource group                              | string | n/a     |
| container_app_environment_id| ID of the Container App Environment                     | string | n/a     |
| container_image             | Container image to deploy                               | string | n/a     |
| cpu                        | CPU limit for the container (vCPU)                      | number | 0.5     |
| memory                     | Memory limit for the container (GiB)                    | number | 1.0     |
| port                       | Port the container listens on                           | number | 8080    |

## Outputs
| Name  | Description                                  |
|-------|----------------------------------------------|
| fqdn  | The FQDN (endpoint URL) of the Container App |

## Reference
- [Terraform azurerm_container_app documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/container_app)
