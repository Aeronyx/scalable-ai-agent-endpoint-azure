# Scalable AI Agent Endpoint on Azure (Terraform)

## Overview
This project provisions a scalable, cost-effective, and production-ready HTTP endpoint for AI agent workloads using Azure Container Apps. It is designed for rapid deployment, automatic scaling, and easy management, with optional deep monitoring via Application Insights.

---

## Architecture Diagram

```mermaid
graph TD
  subgraph "Azure Subscription"
    RG["Resource Group"] --> CAEnv["Container App Environment"]
    CAEnv --> CA["Container App (AI Agent)"]
    CA --> LAW["Log Analytics Workspace"]
    CA --> AI["Application Insights"]
    CA["Container App (AI Agent)"] --> Client["Client (HTTP Requests)"]
  end
```

---

## Components
- **Resource Group:** Logical container for all resources.
- **Log Analytics Workspace:** Centralized logging and diagnostics.
- **Container App Environment:** Secure environment for Azure Container Apps.
- **Container App:** Runs your AI agent container, exposes a public HTTPS endpoint, and autoscale based on HTTP requests.
- **Application Insights (optional):** Deep application monitoring.

---

## Usage

### 1. Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) >= 1.5.6
- Azure CLI authenticated (`az login`)
- An Azure subscription
- Your AI agent container image published to a registry (e.g., Azure Container Registry)

### 2. Configure Variables
Edit `terraform.tfvars` and fill in the required values:

```hcl
# Example terraform.tfvars
resource_group_name = "my-aiagent-rg"
environment_location = "eastus"
log_analytics_workspace_name = "my-aiagent-law"
container_app_environment_name = "my-aiagent-env"
container_app_name = "my-aiagent-app"
container_image = "myregistry.azurecr.io/aiagent:latest"
container_cpu = 0.5
container_memory = 1.0
container_port = 8080
application_insights_name = "my-aiagent-ai" # Set to null to disable
```

### 3. Initialize & Deploy
```sh
terraform init
terraform plan
terraform apply
```

### 4. Output
- The public endpoint URL for your AI agent will be shown as an output.
- Application Insights keys (if enabled) are also output.

---

## Customization & Next Steps
- **Scaling:** Adjust CPU/memory/scale rules in `modules/container_app` as needed.
- **Security:** Add authentication or VNet integration for production.
- **Monitoring:** Tune Application Insights and Log Analytics settings.
- **CI/CD:** Integrate with Azure DevOps or GitHub Actions for automation.

---

## Troubleshooting
- If you encounter errors, use `terraform validate` and check variable values.
- Ensure your container image is accessible from Azure.
- For advanced scenarios, see the module READMEs and Azure documentation.
