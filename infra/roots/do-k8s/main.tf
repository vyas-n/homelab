
resource "kubernetes_namespace_v1" "ns" {
  for_each = {
    argo-cd               = {}
    argo-rollouts         = {}
    cert-manager          = {}
    kargo                 = {}
    kube-prometheus-stack = {}
    kyverno               = {}
    metrics-server        = {}
    policy-reporter       = {}
    tailscale             = {}
  }

  metadata {
    name = each.key
  }
}
