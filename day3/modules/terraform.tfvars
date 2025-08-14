resource_group_name = "rg-eastus-kb"
location            = "East US"
storage_account_name    = "kbstorageacct01"
account_tier            = "Standard"
account_replication_type = "LRS"
vnet_name         = "kb-vnet"
vnet_address_space = ["10.0.0.0/16"]
subnet_name       = "subnet1"
subnet_prefix     = "10.0.1.0/24"
vm_name            = "ubuntu-vm01"
vm_size            = "Standard_B1s"
admin_username     = "azureuser"
ssh_public_key_path = "~/.ssh/id_rsa.pub"

