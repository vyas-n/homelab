/*
 * # HomeZone k8s cluster Root
 *
*/

terraform {
  required_version = ">= 1.11.0"
  backend "s3" {
    endpoints = {
      s3 = "https://nyc3.digitaloceanspaces.com"
    }

    bucket = "tfstates"
    key    = "github.com/vyas-n/homelab/infra/k8s/homezone/terraform"

    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_s3_checksum            = true
    region                      = "us-east-1"

    use_lockfile = true
  }
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = ">= 2.17.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.37.1"
    }
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = ">= 1.19.0"
    }
  }
}

# K8s Cluster Creds:
# - https://registry.terraform.io/providers/digitalocean/digitalocean/latest/docs/resources/kubernetes_cluster#kubernetes-terraform-provider-example

provider "kubernetes" {
  host                   = var.kube_host
  cluster_ca_certificate = var.kube_cluster_ca_cert_data
  client_certificate     = var.kube_client_cert_data
  client_key             = var.kube_client_key_data
}

provider "kubectl" {
  host                   = var.kube_host
  cluster_ca_certificate = var.kube_cluster_ca_cert_data
  client_certificate     = var.kube_client_cert_data
  client_key             = var.kube_client_key_data
  load_config_file       = false
}

provider "helm" {
  kubernetes = {
    host                   = var.kube_host
    cluster_ca_certificate = var.kube_cluster_ca_cert_data
    client_certificate     = var.kube_client_cert_data
    client_key             = var.kube_client_key_data
  }
}
