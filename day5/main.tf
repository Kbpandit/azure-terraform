provider "azurerm" {
  features {}
}

module "resource_group" {
  source              = "../day3/modules/rg"
  resource_group_name = var.resource_group_name
  location            = var.location
}
module "storage_account" {
  source                 = "../day3/modules/storage"
  storage_account_name   = var.storage_account_name
  resource_group_name    = module.resource_group.resource_group_name
  location               = module.resource_group.resource_group_location
  account_tier           = var.account_tier
  account_replication_type = var.account_replication_type
}
