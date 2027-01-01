data "digitalocean_project" "default" {
  name = "Default"
}

data "digitalocean_ssh_key" "vyas_fast_key_1" {
  name = "Vyas-Fast-Key-1"
}

data "digitalocean_kubernetes_versions" "do_k8s" {
  # Grab the latest k8s version slug with `doctl kubernetes options versions`
  version_prefix = "1.37."
}
