module "azuremr_resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_virtual_network" {
  source     = "../../Modules/azurerm_virtual_network"
  vnet       = var.vnet
  depends_on = [module.azuremr_resource_group]
}

module "azurerm_subnet" {
  source     = "../../Modules/azurerm_subnet"
  snet       = var.snet
  depends_on = [module.azurerm_virtual_network]
}

module "azurerm_virtual_machine" {
  source = "../../Modules/azurerm_virtual_machine"
  vms    = var.vms
  depends_on = [ module.azurerm_subnet ]
}