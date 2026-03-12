terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-state-rg"
    storage_account_name = "localapiterraformstate"
    container_name       = "local-tfstate"
    key                  = "container_app.tfstate"
  }
}