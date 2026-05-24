variable "rg_name" {
    type = list(string)
    description = "Name of the resource group to create"
    default = ["rg-dev", "rg-test", "rg-stage", "rg-prod"]
  
}

variable "location" {
    type = string
    description = "Azure region to create the resource group in"
    default = "eastus"
}