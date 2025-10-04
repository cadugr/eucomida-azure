resource "azurerm_virtual_network" "eucomida_vnet" {
  name                = "eucomida-vnet"
  location            = azurerm_resource_group.eucomida_rg.location
  resource_group_name = azurerm_resource_group.eucomida_rg.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "eucomida_aks_subnet" {
  name                 = "eucomida-aks-subnet"
  resource_group_name  = azurerm_resource_group.eucomida_rg.name
  virtual_network_name = azurerm_virtual_network.eucomida_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}