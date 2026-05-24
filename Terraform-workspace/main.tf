resource "azurerm_resource_group" "rg" {
    for_each = toset(var.rg_names)
  name     = "${each.value}-${terraform.workspace}"
  location = var.location

 tags = {
    environment = terraform.workspace
  }

}
