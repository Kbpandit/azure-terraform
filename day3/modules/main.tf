provider "azurerm" {
  features {}
  }

module "resource_group" {
  source              = "./rg"
  resource_group_name = var.resource_group_name
  location            = var.location
}

# Create Storage Account in the same RG
module "storage_account" {
  source                 = "./storage"
  storage_account_name   = var.storage_account_name
  resource_group_name    = module.resource_group.resource_group_name
  location               = module.resource_group.resource_group_location
  account_tier           = var.account_tier
  account_replication_type = var.account_replication_type
}

module "vnet" {
  source              = "./vnet"
  vnet_name           = var.vnet_name
  address_space       = var.vnet_address_space
  subnet_name         = var.subnet_name
  subnet_prefix       = [var.subnet_prefix]
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location
}

# Public IP for VM
resource "azurerm_public_ip" "ubuntu_vm_pip" {
  name                = "${var.vm_name}-pip"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name
  allocation_method   = "Dynamic"
  sku                 = "Basic"
}

# Network Interface
resource "azurerm_network_interface" "ubuntu_vm_nic" {
  name                = "${var.vm_name}-nic"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = module.vnet.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.ubuntu_vm_pip.id
  }
}

# Ubuntu VM
resource "azurerm_linux_virtual_machine" "ubuntu_vm" {
  name                = var.vm_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.ubuntu_vm_nic.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }
}
