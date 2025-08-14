variable "resource_group_name" {
  description = "Existing Resource Group name"
  type        = string
}

variable "storage_account_name" {
  description = "Unique Storage Account name"
  type        = string
}

variable "account_tier" {
  description = "Storage Account tier"
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Replication type"
  type        = string
  default     = "LRS"
}
