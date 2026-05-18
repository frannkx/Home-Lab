variable "proxmox_api_token" {
  type        = string
  description = "Token de la API de Proxmox para el entorno de DEV"
  sensitive   = true # Esto oculta el token en las salidas de la pantalla
}