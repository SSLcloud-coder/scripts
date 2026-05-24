resource "azurerm_storage_account" "sg-01" {
  name                     = var.storage_name1
  resource_group_name      = var.rg_name1
  location                 = var.rg_location
  account_tier             = "Standard"
  account_replication_type = "LRS"

depends_on = [ azurerm_resource_group.rg1 ]
  
}

resource "azurerm_storage_account" "sg-02" {
  name                     = var.storage_name2
  resource_group_name      = var.rg_name2
  location                 = var.rg_location
  account_tier             = "Standard"
  account_replication_type = "LRS"

depends_on = [ azurerm_resource_group.rg2 ]

}

resource "azurerm_storage_account" "sg-03" {
  name                     = var.storage_name3
  resource_group_name      = var.rg_name3
  location                 = var.rg_location
  account_tier             = "Standard"
  account_replication_type = "LRS"

depends_on = [ azurerm_resource_group.rg3 ]

}