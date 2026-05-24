module "resource_group" {
  source = "../RG"
  #...
}

module "storage_account" {
  depends_on = [ module.resource_group ]
  source = "../storage"
  #...
}