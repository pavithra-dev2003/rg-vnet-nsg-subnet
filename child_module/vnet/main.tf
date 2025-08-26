resource "azurerm_virtual_network" "vnet1" {
  name                = var.network_name
  address_space       = var.virtual_address
  location            = var.rg_location
  resource_group_name = var.rg_name
}
