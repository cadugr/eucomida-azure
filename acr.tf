resource "azurerm_container_registry" "acreucomida" {
  name                = "acreucomida"
  resource_group_name = azurerm_resource_group.eucomida_rg.name
  location            = azurerm_resource_group.eucomida_rg.location
  sku                 = "Basic"
  admin_enabled       = true

}

resource "azurerm_role_assignment" "role_assignment" {
  role_definition_name             = "AcrPull"
  skip_service_principal_aad_check = true
  scope                            = azurerm_container_registry.acreucomida.id
  principal_id                     = azurerm_kubernetes_cluster.eucomida_k8s.kubelet_identity[0].object_id
}