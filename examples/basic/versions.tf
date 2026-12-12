terraform {
  required_version = ">= 1.6"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.125.0"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
}

variable "proxmox_endpoint" {
  description = "Proxmox VE API endpoint supplied through TF_VAR_proxmox_endpoint"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox VE API token supplied through TF_VAR_proxmox_api_token"
  type        = string
  sensitive   = true
}
