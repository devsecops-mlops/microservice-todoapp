module "rg" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "aks_cluster" {
  depends_on  = [module.rg]
  source      = "../../modules/azurerm_aks_cluster"
  aks_cluster = var.aks_cluster

}
