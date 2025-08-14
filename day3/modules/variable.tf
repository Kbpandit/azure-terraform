variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region for resources"
}

variable "storage_account_name" {
  type        = string
  description = "Name of the Storage Account"
}

variable "account_tier" {
  type        = string
  description = "Storage Account tier"
  default     = "Standard"
}

variable "account_replication_type" {
  type        = string
  description = "Replication type for Storage Account"
  default     = "LRS"
}

variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the Virtual Network"
}

variable "subnet_name" {
  type        = string
  description = "Name of the subnet"
}

variable "subnet_prefix" {
  type        = string
  description = "CIDR block for the subnet"
}
variable "vm_name" {
  description = "Name of the Ubuntu VM"
  type        = string
}

variable "vm_size" {
  description = "Size of the VM"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
}
