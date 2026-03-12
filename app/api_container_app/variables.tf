variable "container_app" {
  description = "Container app name"
  type        = string
  default     = "api-container-app"
}

variable "container_image" {
  description = "Docker image"
  default     = "apiacrkundan003.azurecr.io/fastapi-app:v2"
}