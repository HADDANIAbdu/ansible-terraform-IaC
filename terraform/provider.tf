terraform {
  required_providers {
    proxmox = {
        source = "telmate/proxmox"
        version = "= 3.0.2-rc04"
    }
  }
}

provider "proxmox" {
    pm_api_url = var.proxmox_api_url
    pm_token_id = var.proxmox_token_id
    pm_token_secret = var.proxmox_token_secret
}