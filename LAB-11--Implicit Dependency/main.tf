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
  name     = "rg-network-implicit-demo"
  location = "centralindia"
}

# ===============================
# Virtual Network
# ===============================

resource "azurerm_virtual_network" "vnet_demo" {
  name                = "vnet-implicit-demo"
  location            = azurerm_resource_group.rg_demo.location
  resource_group_name = azurerm_resource_group.rg_demo.name
  address_space       = ["10.0.0.0/16"]
}

# ===============================
# Subnet
# ===============================

resource "azurerm_subnet" "subnet_demo" {
  name                 = "subnet-implicit-demo"
  resource_group_name  = azurerm_resource_group.rg_demo.name
  virtual_network_name = azurerm_virtual_network.vnet_demo.name
  address_prefixes     = ["10.0.1.0/24"]
}