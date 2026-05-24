terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.61.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# ===============================
# Resource Group
# ===============================

resource "azurerm_resource_group" "rg_demo" {
  name     = "rg-storage-implicit-demo"
  location = "centralindia"
}

# ===============================
# Storage Account
# ===============================

resource "azurerm_storage_account" "st_demo" {
  name                     = "stimplicitdemo12345"   # globally unique
  resource_group_name      = azurerm_resource_group.rg_demo.name
  location                 = azurerm_resource_group.rg_demo.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
}