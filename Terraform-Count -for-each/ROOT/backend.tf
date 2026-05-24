

terraform {

   backend "azurerm" {   
    use_cli              = true                                   # Can also be set via `ARM_USE_CLI` environment variable.
    use_azuread_auth     = true                               # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "7c63f391-ea5f-49de-81f2-177d668404e3"  # Can also be set via `ARM_TENANT_ID` environment variable. # Can also be set via `ARM_CLIENT_ID` environment variable.
    storage_account_name = "sslbackendstorage234567r" # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "statecontainerssl"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "prod.tfstate"                # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }

}

