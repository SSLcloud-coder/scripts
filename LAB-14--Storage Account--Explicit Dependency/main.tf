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
  name     = "rg-storage-explicit-demo"
  location = "centralindia"
}

# ===============================
# Storage Account
# ===============================

resource "azurerm_storage_account" "st_demo" {

  # 🔥 Explicit Dependency
  depends_on = [azurerm_resource_group.rg_demo]

  name                = "stexplicitdemo12345" # globally unique
  resource_group_name = "rg-storage-explicit-demo"
  location            = "centralindia"

  account_tier             = "Standard"
  account_replication_type = "LRS"
}