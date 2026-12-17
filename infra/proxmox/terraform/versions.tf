/*
 * # Proxmox Root
 *
*/

terraform {
  required_version = ">= 1.11.0"
  backend "s3" {
    endpoints = {
      s3 = "https://nyc3.digitaloceanspaces.com"
    }

    bucket = "tfstates"
    key    = "github.com/vyas-n/homelab/infra/proxmox/terraform"

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_s3_checksum            = true
    region                      = "us-east-1"

    use_lockfile = true
  }
  required_providers {
    time = {
      source  = "hashicorp/time"
      version = ">= 0.13.0"
    }
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.73.0"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = ">= 2.3.6"
    }
    unifi = {
      source  = "ubiquiti-community/unifi"
      version = ">= 0.41.2"
    }
  }
}

provider "cloudinit" {}

provider "time" {}

provider "proxmox" {
  ssh {
    private_key = var.proxmox_ve_ssh_private_key
  }
}

provider "unifi" {}
