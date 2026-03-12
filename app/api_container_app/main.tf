data "terraform_remote_state" "infra" {
  backend = "azurerm"

  config = {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "localapiterraformstate"
    container_name       = "local-tfstate"
    key                  = "fastapi-v1.tfstate"
  }
}

resource "azurerm_container_app" "fastapi" {
  name                         = var.container_app
  container_app_environment_id = data.terraform_remote_state.infra.outputs.container_app_environment_id
  resource_group_name          = data.terraform_remote_state.infra.outputs.resource_group_name
  revision_mode                = "Single"

  template {
    min_replicas = 0
    max_replicas = 10

    container {
      name   = "fastapi"
      image  = var.container_image
      cpu    = 0.5
      memory = "1Gi"
    }
  }

  ingress {
    external_enabled = true
    target_port      = 8000

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  registry {
    server               = data.terraform_remote_state.infra.outputs.acr_login_server
    username             = data.terraform_remote_state.infra.outputs.acr_admin_username
    password_secret_name = "acr-password"
  }

  secret {
    name  = "acr-password"
    value = data.terraform_remote_state.infra.outputs.acr_admin_password
  }
}