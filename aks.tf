resource "azurerm_kubernetes_cluster" "eucomida_k8s" {
  name                = "eucomida-k8s"
  location            = azurerm_resource_group.eucomida_rg.location
  resource_group_name = azurerm_resource_group.eucomida_rg.name
  dns_prefix          = "eucomida-k8s"
  kubernetes_version  = "1.32"

  network_profile {
    network_plugin     = "kubenet"
    service_cidr       = "10.1.0.0/16"
    dns_service_ip     = "10.1.0.10"
  }

  default_node_pool {
    name           = "default"
    node_count     = 2
    vm_size        = "Standard_D2_v3"
    vnet_subnet_id = azurerm_subnet.eucomida_aks_subnet.id
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "qa"
  }
}

# Caso deseje adicionar um node pool adicional, descomente o código abaixo e ajuste conforme necessário
# resource "azurerm_kubernetes_cluster_node_pool" "dop_node_pool" {
#   name                  = "dop"
#   kubernetes_cluster_id = azurerm_kubernetes_cluster.dop_k8s.id
#   vm_size               = "Standard_D2_v3"
#   node_count            = 2
#   vnet_subnet_id = azurerm_subnet.dop_aks_subnet.id

#   tags = {
#     Environment = "qa"
#   }
# }

# vai atualizar o kubeconfig com o kubeconfig do AKS após a criação do AKS
resource "local_file" "eucomida_k8s_config" {
  content  = azurerm_kubernetes_cluster.eucomida_k8s.kube_config_raw
  filename = "kubeconfig.yaml"
}