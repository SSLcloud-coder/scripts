resource "azurerm_resource_group" "rg" {
  count    = var.rg_count
  name     = "${var.rg_name}-${count.index + 1}"
  location = var.location
}

