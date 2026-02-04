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

