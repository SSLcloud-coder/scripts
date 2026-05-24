terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.67.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "87bb13ce-9b58-4f0e-8196-41faa1c2ddd6"
  features {}
}

resource "azurerm_resource_group" "rg-drift" {
  name     = "rg-drift"
  location = "West Europe"
}

resource "azurerm_storage_account" "codedrift234567" {
  name                     = "codedrift234567"
  resource_group_name      = azurerm_resource_group.rg-drift.name
  location                 = azurerm_resource_group.rg-drift.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "dev"
  }

  

}

import {
  to = azurerm_storage_account.codedrift234567
  id = "/subscriptions/87bb13ce-9b58-4f0e-8196-41faa1c2ddd6/resourceGroups/rg-drift/providers/Microsoft.Storage/storageAccounts/codedrift234567"
}