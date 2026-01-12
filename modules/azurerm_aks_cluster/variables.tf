variable "aks_cluster" {
  type = map(object({
    cluster_name       = string
    location           = string
    rg_name            = string
    dns_prefix         = string
    kubernetes_version = string
    tags               = map(string)
    default_node_pool = object({
      node_name  = string
      node_count = number
      vm_size    = string
      max_pods   = number
    })
  }))

}
