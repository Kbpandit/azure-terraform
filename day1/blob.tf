/*
# Storage Account
resource "azurerm_storage_account" "storage" {
  name                     = "demostorageacctkb123"  # Must be globally unique
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  
}

# Blob Container
resource "azurerm_storage_container" "blob_container" {
  name                  = "mycontainer"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private" # or "blob" for public read
}
*/