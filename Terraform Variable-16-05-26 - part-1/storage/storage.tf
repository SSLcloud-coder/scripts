resource "azurerm_storage_account" "sg-01" {
  name                     = "ssl2345690storage"
  resource_group_name      = "rg1"
  location                 = "eastus"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  
}

resource "azurerm_storage_account" "sg-02" {
  name                     = "ssl2345690storage23"
  resource_group_name      = "rg2"
  location                 = "eastus"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

resource "azurerm_storage_account" "sg-03" {
  name                     = "ssl2345690storage4567"
  resource_group_name      = "rg3"
  location                 = "eastus"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  
}