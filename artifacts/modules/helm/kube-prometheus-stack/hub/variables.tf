variable "kubernetes_namespace" {
  type = string
}

variable "storage_class_name" {
  type = string
}

variable "ingress_class" {
  type = string
}

variable "ingress_annotations" {
  type = map(string)
}

variable "ingress_hosts" {
  description = "example format: grafana"
  type = object({
    grafana = string
  })
}

variable "ingress_domains" {
  description = "example format: grafana.example.com"

  type = object({
    grafana = string
  })
}
