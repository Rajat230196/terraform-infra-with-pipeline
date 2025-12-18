module "azurerm_resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../Modules/azurerm_vnet_subnet"
  vnet       = var.vnet
}

module "azurerm_public_ip" {

  source = "../../Modules/azurerm_pip"
  Pips   = var.Pips
}

module "azurerm_linux_virtual_machine" {
  depends_on = [module.azurerm_resource_group, module.azurerm_virtual_network]
  source     = "../../Modules/azurerm_vm"
  rvm        = var.rvm
}