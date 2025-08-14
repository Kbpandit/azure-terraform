variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region for the resource group"
}

variable "storage_account_name" {
  type        = string
  description = "Name of the storage account"
}

variable "account_tier" {
  type        = string
  default     = "Standard"
  description = "Storage account performance tier"
}

variable "account_replication_type" {
  type        = string
  default     = "LRS"
  description = "Replication type for the storage account"
}

