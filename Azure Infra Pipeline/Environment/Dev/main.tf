module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_virtual_network"
  vnets      = var.vnets
}

module "subnet" {
  depends_on = [module.resource_group, module.virtual_network]
  source     = "../../Modules/azurerm_subnet"
  subnets    = var.subnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_public_ip"
  pips       = var.pips
}

module "network_interface" {
  depends_on = [module.subnet]
  source     = "../../Modules/azurerm_network_interface"
  nics       = var.nics
}

module "network_security_group" {
  depends_on = [module.network_interface]
  source     = "../../Modules/azurerm_network_security_group"
  nsgs       = var.nsgs
}

module "linux_virtual_machine" {
  depends_on = [module.network_interface]
  source     = "../../Modules/azurerm_linux_virtual_machine"
  vms        = var.vms
}