resource  "azurerm_virtual_network" "vnet" {
   for_each = var.vnet
   
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    name = each.value.virtual_network_name
    address_space = each.value.address_space

}