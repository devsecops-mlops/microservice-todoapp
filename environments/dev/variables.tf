variable "rgs" {
  description = "Map of resource groups with configuration details"
  type = map(object({
    rg_name    = string
    location   = string
    managed_by = optional(string)      # optional: allows omitting
    tags       = optional(map(string)) # optional: allows empty tags
  }))
}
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
variable "acr" {
  type = map(object({
    acr_name      = string
    rg_name       = string
    location      = string
    sku           = string
    admin_enabled = bool
  }))

}

variable "sqlserver" {
  type = map(object({
    server_name         = string
    location            = string
    rg_name             = string
    admin_login         = string
    admin_password      = string
    version             = string
    minimum_tls_version = string
  }))

}

variable "ms_db" {
  type = map(object({
    db_name      = string
    collation    = string
    license_type = string
    max_size_gb  = number
    sku_name     = string
    enclave_type = string
    server_name  = string
    rg_name      = string
  }))

}
