/*
 * # UniFi Root
 *
*/

terraform {
  required_version = ">= 1.11.0"
  # cloud {
  #   organization = "vyas-n"
  #   workspaces {
  #     name = "unifi"
  #   }
  # }
  backend "s3" {
    endpoints = {
      s3 = "https://nyc3.digitaloceanspaces.com"
    }

    bucket = "tfstates"
    key    = "github.com/vyas-n/homelab/infra/unifi/terraform"

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_s3_checksum            = true
    region                      = "us-east-1"

    use_lockfile = true
  }
  required_providers {
    unifi = {
      source  = "ubiquiti-community/unifi"
      version = ">= 0.41.3"
    }
  }
}

provider "unifi" {}
