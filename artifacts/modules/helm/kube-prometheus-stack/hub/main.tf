resource "random_password" "admin_password" {
  length = 24
}

resource "kubernetes_secret_v1" "admin_account_creds" {
  metadata {
    name      = "admin-account-creds"
    namespace = var.kubernetes_namespace
  }

  data = {
    admin-user     = "admin"
    admin-password = random_password.admin_password.result
  }
}


# ref: https://artifacthub.io/packages/helm/kube-prometheus-stack-oci/kube-prometheus-stack
resource "helm_release" "kube_prometheus_stack" {
  chart      = "kube-prometheus-stack"
  repository = "oci://ghcr.io/prometheus-community/charts"
  name       = "kube-prometheus-stack"
  namespace  = var.kubernetes_namespace
  version    = "96.11.0"
  lint       = true
  wait       = true

  values = concat(
    [
      # Sort the fileset to preserve the ordering of the values files
      for file in sort(fileset(path.module, "values/*.{yaml,yml}")) :
      # Decode & encode to remove yaml comments & formatting from diff calculations
      yamlencode(yamldecode(file("${path.module}/${file}")))
      ], [yamlencode({
        grafana = {
          admin = {
            existingSecret = kubernetes_secret_v1.admin_account_creds.metadata[0].name
            userKey        = "admin-user"
            passwordKey    = "admin-password"
          }
          ingress = {
            enabled          = true
            ingressClassName = var.ingress_class
            annotations      = var.ingress_annotations
            tls = [{
              secretName = "${var.ingress_hosts.grafana}-tls"
              hosts = [
                var.ingress_domains.grafana
              ]
            }]
          }
          persistence = {
            storageClassName = var.storage_class_name
          }
        }
        prometheus = {
          prometheusSpec = {
            storageSpec = {
              volumeClaimTemplate = {
                spec = {
                  storageClassName = var.storage_class_name
                }
              }
            }
          }
        }
    })]
  )
}
