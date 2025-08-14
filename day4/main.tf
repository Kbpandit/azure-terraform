provider "azurerm" {
  features {}
 }

# Read the existing RG details created in day3
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

# Create the new storage account inside existing RG
resource "azurerm_storage_account" "sa" {
  name                     = var.storage_account_name
  resource_group_name      = data.azurerm_resource_group.existing.name
  location                 = data.azurerm_resource_group.existing.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  tags = {
    environment = "dev"
  }
}
