resource "azurerm_mssql_server" "mysql_server" {
  for_each                     = var.sqlserver
  name                         = each.value.server_name
  location                     = each.value.location
  resource_group_name          = each.value.rg_name
  administrator_login          = each.value.admin_login
  administrator_login_password = each.value.admin_password
  version                      = each.value.version
  minimum_tls_version          = each.value.minimum_tls_version

}
