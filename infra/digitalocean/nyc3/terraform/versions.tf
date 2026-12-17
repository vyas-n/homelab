/*
 * # DigitalOcean NYC3 Root
 *
*/

terraform {
  required_version = ">= 1.11.0"
  # cloud {
  #   organization = "vyas-n"
  #   workspaces {
  #     name = "digitalocean_nyc3"
  #   }
  # }
  backend "s3" {
    endpoints = {
      s3 = "https://nyc3.digitaloceanspaces.com"
    }

    bucket = "tfstates"
    key    = "github.com/vyas-n/homelab/infra/digitalocean/nyc3/terraform"

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_s3_checksum            = true
    region                      = "us-east-1"

    use_lockfile = true
  }

  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = ">= 2.67.0"
    }
  }
}

provider "digitalocean" {}
