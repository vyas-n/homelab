
resource "kubernetes_namespace_v1" "argo_cd" {
  metadata {
    name = "argo-cd"
  }
}

resource "kubernetes_namespace_v1" "argo_rollouts" {
  metadata {
    name = "argo-rollouts"
  }
}

resource "kubernetes_namespace_v1" "kargo" {
  metadata {
    name = "kargo"
  }
}

resource "kubernetes_namespace_v1" "cert_manager" {
  metadata {
    name = "cert-manager"
  }
}

resource "kubernetes_namespace_v1" "tailscale" {
  metadata {
    name = "tailscale"
  }
}

resource "kubernetes_namespace_v1" "metrics_server" {
  metadata {
    name = "metrics-server"
  }
}

resource "kubernetes_namespace_v1" "kube_prometheus_stack" {
  metadata {
    name = "kube-prometheus-stack"
  }
}
