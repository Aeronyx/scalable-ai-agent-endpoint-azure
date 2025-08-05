# Azure Container App for AI Agent Endpoint
# This resource deploys a containerized AI agent, exposes it via HTTPS, and autoscale based on HTTP requests.

resource "azurerm_container_app" "main" {
  name                         = var.container_app_name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = var.container_app_environment_id
  revision_mode                = "Single" # Simpler deployment model

  template {
    container {
      name   = var.container_app_name
      image  = var.container_image
      cpu    = var.cpu
      memory = var.memory
      env {
        name  = "PORT"
        value = tostring(var.port)
      }
    }
  }
  # Public HTTPS ingress
  ingress {
    external_enabled = true
    target_port      = var.port
    transport        = "auto" # Enables HTTP/HTTPS
    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }
  # Autoscale based on concurrent HTTP requests
  scale {
    rule {
      name     = "httpscale"
      type     = "http"
      metadata = {
        concurrentRequests = "50"
      }
    }
  }
}
