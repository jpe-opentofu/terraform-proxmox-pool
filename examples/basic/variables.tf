variable "proxmox_endpoint" {
  description = "Proxmox VE API endpoint supplied through TF_VAR_proxmox_endpoint"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox VE API token supplied through TF_VAR_proxmox_api_token"
  type        = string
  sensitive   = true
}
