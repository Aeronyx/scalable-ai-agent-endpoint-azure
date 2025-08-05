# Root Terraform variables for the AI Agent Endpoint on Azure
# Fill in these values with your actual Azure resource names and settings before applying.

# Azure region for all resources
environment_location = "eastus" # Azure region (e.g., eastus, westeurope)

# Resource Group
resource_group_name = "my-aiagent-rg" # Name for the Azure Resource Group

# Log Analytics Workspace
log_analytics_workspace_name = "my-aiagent-law" # Name for Log Analytics Workspace

# Container App Environment
container_app_environment_name = "my-aiagent-env" # Name for Container App Environment

# Container App
container_app_name = "my-aiagent-app" # Name for the Container App
container_image = "myregistry.azurecr.io/aiagent:latest" # Container image (update with your image)
container_cpu = 0.5 # CPU cores (e.g., 0.5, 1.0)
container_memory = 1.0 # Memory in GB (e.g., 1.0, 2.0)
container_port = 8080 # Port your app listens on (e.g., 80, 8080)

# Application Insights (optional)
application_insights_name = "my-aiagent-ai" # Set to null to disable Application Insights
