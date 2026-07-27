module "azurerm_resource_group" {
  source = "../../moduls/azurerm_rg"
  rgs    = var.rgs
}
module "az_vnet" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../moduls/azurerm_vnet"
  vnets      = var.vnets
}
module "az_subnet" {
  depends_on = [module.az_vnet]
  source     = "../../moduls/azurerm_subnet"
  subnets    = var.subnets
}
module "az_pip" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../moduls/azurerm_pip"
  pips       = var.pips
}
module "az_vm" {
  depends_on = [module.az_subnet]
  source     = "../../moduls/azurerm_vm"
  vms        = var.vms

}