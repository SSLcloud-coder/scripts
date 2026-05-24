variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "rg_names" {
  description = "Base RG names"
  type        = list(string)
  default     = ["test-rg-1", "test-rg-2"]
}