module "rg" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "aks_cluster" {
  depends_on  = [module.rg]
  source      = "../../modules/azurerm_aks_cluster"
  aks_cluster = var.aks_cluster

}

module "acr" {
  source = "../../modules/azurerm_acr"
  depends_on = [ module.rg ]
  acr = var.acr

}

module "sql_server" {
  depends_on = [ module.rg ]
  source = "../../modules/azurerm_sql_server"
  sqlserver = var.sqlserver
}

module "sql_db" {
  depends_on = [ module.sql_server ]
  source = "../../modules/azurerm_mssql_db"
  ms_db = var.ms_db

}
