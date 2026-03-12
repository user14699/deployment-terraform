resource "azurerm_resource_group" "rg" {
  name     = "terraform-state-rg"
  location = "Central India"
}

resource "azurerm_storage_account" "tfstate" {
  name                     = "localapiterraformstate"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "local-tfstate"
  storage_account_name  = azurerm_storage_account.tfstate.name
  container_access_type = "private"
}