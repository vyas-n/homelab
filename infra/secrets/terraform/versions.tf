/*
 * # Secrets Seeding Root
 *
 * This Terraform workspace is used to sync secrets/tokens from 1Password over to the various places that they are used.
 * It will store its state in Terraform Cloud, but only execute locally.
 * The files are named after the location that the secrets are synchronized to (not necessarily the provider that the credentials are used for)
*/

terraform {
  required_version = ">= 1.11.0"
  backend "s3" {
    endpoints = {
      s3 = "https://nyc3.digitaloceanspaces.com"
    }

    bucket = "tfstates"
    key    = "github.com/vyas-n/homelab/infra/secrets/terraform"

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_s3_checksum            = true
    region                      = "us-east-1"

    use_lockfile = true
  }
  required_providers {
    tfe = {
      source  = "hashicorp/tfe"
      version = ">= 0.69.0"
    }
    onepassword = {
      source  = "1Password/onepassword"
      version = ">= 2.1.2"
    }
    time = {
      source  = "hashicorp/time"
      version = ">= 0.13.1"
    }
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.83.2"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "< 5.0.0"
    }
    github = {
      source  = "integrations/github"
      version = ">= 6.9.0"
    }
    zerossl = {
      source  = "toowoxx/zerossl"
      version = ">= 0.1.1"
    }
  }
}

provider "onepassword" {
  # verify that this matches with: `op account ls | from ssv | get "URL".0`
  account = "my.1password.com"
}

provider "tfe" {
  organization = "vyas-n"
  token        = ephemeral.onepassword_item.tfcloud_pat.credential
}

provider "time" {}

provider "zerossl" {}

provider "proxmox" {
  endpoint = "https://proxmox-1.hosts.vyas-n.dev/"
  # If self-signed TLS certificate is in use
  # insecure  = true
  api_token = "root@pam!onepass=${ephemeral.onepassword_item.proxmox_api_token.credential}"
}

locals {
  # TODO: dynamically retrieve this via terraform
  cloudflare_account_id = "9d555bdc06c117b4b4498c14853cbae6"
}

provider "cloudflare" {
  api_token = ephemeral.onepassword_item.cloudflare_api_token.credential
}

provider "github" {
  owner = "vyas-n"
  # TODO: for some reason the github provider doesn't seem to use this credential when provided.
  token = ephemeral.onepassword_item.gh_pat.credential
}
