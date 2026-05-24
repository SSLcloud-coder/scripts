terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.20.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "87bb13ce-9b58-4f0e-8196-41faa1c2ddd6"
}

resource "azurerm_resource_group" "rg-1" {
  name     = "rg-1"
  location = "West Europe"

}
