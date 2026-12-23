# DigitalOcean do-k8s Root

## Requirements

| Name         | Version   |
|--------------|-----------|
| terraform    | >= 1.11.0 |
| digitalocean | >= 2.67.0 |
| helm         | >= 3.0.2  |
| kubectl      | >= 1.19.0 |
| kubernetes   | >= 2.38.0 |
| random       | >= 3.9.1  |
| tailscale    | >= 0.22.0 |

## Providers

| Name         | Version |
|--------------|---------|
| digitalocean | 2.113.0 |
| kubernetes   | 3.6.0   |

## Modules

| Name                    | Source                          | Version |
|-------------------------|---------------------------------|---------|
| argo\_cd                | ./modules/argo-cd               | n/a     |
| argo\_rollouts          | ./modules/argo-rollouts         | n/a     |
| cert\_manager           | ./modules/cert-manager          | n/a     |
| kargo                   | ./modules/kargo                 | n/a     |
| kube\_prometheus\_stack | ./modules/kube-prometheus-stack | n/a     |
| metrics\_server         | ./modules/metrics-server        | n/a     |
| tailscale\_operator     | ./modules/tailscale-operator    | n/a     |

## Resources

| Name                                                                                                                                                    | Type        |
|---------------------------------------------------------------------------------------------------------------------------------------------------------|-------------|
| [kubernetes_manifest.homepage_kargo_project](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest)               | resource    |
| [kubernetes_namespace_v1.argo_cd](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                      | resource    |
| [kubernetes_namespace_v1.argo_rollouts](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                | resource    |
| [kubernetes_namespace_v1.cert_manager](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                 | resource    |
| [kubernetes_namespace_v1.kargo](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                        | resource    |
| [kubernetes_namespace_v1.kube_prometheus_stack](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)        | resource    |
| [kubernetes_namespace_v1.metrics_server](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)               | resource    |
| [kubernetes_namespace_v1.tailscale](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                    | resource    |
| [digitalocean_kubernetes_cluster.do_k8s](https://registry.terraform.io/providers/digitalocean/digitalocean/latest/docs/data-sources/kubernetes_cluster) | data source |

## Outputs

| Name                    | Description |
|-------------------------|-------------|
| kargo                   | n/a         |
| kube\_prometheus\_stack | n/a         |
