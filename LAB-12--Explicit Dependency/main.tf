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
  name     = "rg-network-explicit-demo"
  location = "centralindia"
}

# ===============================
# Virtual Network
# ===============================

resource "azurerm_virtual_network" "vnet_demo" {

  depends_on = [azurerm_resource_group.rg_demo]

  name                = "vnet-explicit-demo"
  location            = "centralindia"
  resource_group_name = "rg-network-explicit-demo"
  address_space       = ["10.0.0.0/16"]
}

# ===============================
# Subnet
# ===============================

resource "azurerm_subnet" "subnet_demo" {

  depends_on = [azurerm_virtual_network.vnet_demo]

  name                 = "subnet-explicit-demo"
  resource_group_name  = "rg-network-explicit-demo"
  virtual_network_name = "vnet-explicit-demo"
  address_prefixes     = ["10.0.1.0/24"]
}