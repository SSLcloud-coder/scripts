resource "azurerm_storage_account" "stg" {
  count                    = var.rg_count
  name                     = "storageassl3456780hj${count.index + 1}"
  resource_group_name      =  "${var.rg_name}-${count.index + 1}"
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  
depends_on = [azurerm_resource_group.rg]
}