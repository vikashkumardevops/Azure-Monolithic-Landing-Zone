resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsgs
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags

  security_rule {
    name                       = each.value.rule_name
    priority                   = each.value.priority
    direction                  = each.value.direction
    access                     = each.value.access
    protocol                   = each.value.protocol
    source_port_range          = each.value.source_port_range
    destination_port_range     = each.value.destination_port_range
    source_address_prefix      = each.value.source_address_prefix
    destination_address_prefix = each.value.destination_address_prefix
  }
}

#Associate NSG with NIC

resource "azurerm_network_interface_security_group_association" "nsg_nic" {
  for_each                  = var.nsgs
  network_interface_id      = data.azurerm_network_interface.nic_data[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}