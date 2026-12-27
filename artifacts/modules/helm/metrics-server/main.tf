
# ref: https://artifacthub.io/packages/helm/metrics-server/metrics-server
resource "helm_release" "metrics_server" {
  chart      = "metrics-server"
  repository = "https://kubernetes-sigs.github.io/metrics-server"
  name       = "metrics-server"
  namespace  = var.kubernetes_namespace
  version    = "3.14.0"
  lint       = true
  wait       = true

  values = concat(
    [
      # Sort the fileset to preserve the ordering of the values files
      for file in sort(fileset(path.module, "values/*.{yaml,yml}")) :
      # Decode & encode to remove yaml comments & formatting from diff calculations
      yamlencode(yamldecode(file("${path.module}/${file}")))
      ], [yamlencode({

    })]
  )
}
