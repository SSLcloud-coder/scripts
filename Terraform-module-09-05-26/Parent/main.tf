terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "b5d532e2-e07f-437d-a41c-162b6411cf85"
}

module "rg" {
  source = "../Resource-group"                                                                                                 
}

module "storage" {
  depends_on = [ module.rg ]
  source = "../Storage-account"
}