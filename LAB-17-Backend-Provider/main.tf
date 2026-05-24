terraform {
  backend "azurerm" {
    resource_group_name  = "rg-storage"                           # Can be passed via `-backend-config=`"resource_group_name=<resource group name>"` in the `init` command.
    use_cli              = true                                   # Can also be set via `ARM_USE_CLI` environment variable.
    use_azuread_auth     = true                                   # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "15906d48-0e12-4ca3-b2bf-9579878c8b57" # Can also be set via `ARM_TENANT_ID` environment variable. Azure CLI will fallback to use the connected tenant ID if not supplied.
    storage_account_name = "sslstorage123"                        # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "tffilecontainer"                      # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "my.project.tfstate"                   # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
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

resource "azurerm_storage_account" "example" {
  name                     = "sslstorage123new56"
  resource_group_name      = azurerm_resource_group.rg-1.name
  location                 = azurerm_resource_group.rg-1.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

}









