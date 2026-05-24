terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "87bb13ce-9b58-4f0e-8196-41faa1c2ddd6"
  features {}
}

resource "azurerm_resource_group" "RG-1" {
  name     = "rg-1"
  location = "West Europe"
}



resource "azurerm_storage_account" "sslstorage123456" {
  depends_on               = [azurerm_resource_group.RG-1]
  name                     = "sslstorage123456test"
  resource_group_name      = "rg-1"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}