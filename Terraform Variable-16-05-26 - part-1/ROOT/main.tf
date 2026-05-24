terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.73.0"
    }
  }
   backend "azurerm" {   
    use_cli              = true                                   # Can also be set via `ARM_USE_CLI` environment variable.
    use_azuread_auth     = true                               # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "778139a6-6027-4637-ba6c-1bae021b8152"  # Can also be set via `ARM_TENANT_ID` environment variable. # Can also be set via `ARM_CLIENT_ID` environment variable.
    storage_account_name = "sslbackendstorage2345678" # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "statecontainer"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "prod.tfstate"                # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}

module "resource_group" {
  source = "../RG"
  #...
}

module "storage_account" {
  depends_on = [ module.resource_group ]
  source = "../storage"
  #...
}


 





