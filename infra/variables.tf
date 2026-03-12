variable "location" {
  default = "East US"
}

variable "resource_group" {
    default = "api-rg"
}

variable "container_registry" {
    default = "apiacrkundan003"
}

variable "key_vault" {
    default = "apikvkundan01"
}

variable "key_vault_secret" {
    default = "acr-admin-password"
}

variable "log_analytics_workspace" {
    default = "api-log-workspace"
}

variable "container_app_environment" {
    default = "api-v1-env"
}

variable "container_app" {
    default = "api-container-app"
}