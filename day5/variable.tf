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

