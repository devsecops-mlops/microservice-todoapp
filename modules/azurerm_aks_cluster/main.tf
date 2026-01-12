resource "azurerm_kubernetes_cluster" "example" {
  for_each = var.aks_cluster

  name                = each.value.cluster_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  dns_prefix          = each.value.dns_prefix
  kubernetes_version  = each.value.kubernetes_version
  tags                = each.value.tags

  default_node_pool {
      name       = each.value.default_node_pool.node_name
      node_count = each.value.default_node_pool.node_count
      vm_size    = each.value.default_node_pool.vm_size
      max_pods   = each.value.default_node_pool.max_pods
  }

  identity {
    type = "SystemAssigned"
  }

}



