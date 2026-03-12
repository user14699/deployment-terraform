output "container_app_name" {
  value = azurerm_container_app.fastapi.name
}

output "container_app_url" {
  value = azurerm_container_app.fastapi.latest_revision_fqdn
}