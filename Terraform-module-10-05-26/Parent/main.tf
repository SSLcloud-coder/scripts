module "rg" {
  source = "../Resource-group"                                                                                                 
}

module "storage" {
  depends_on = [ module.rg ]
  source = "../Storage-account"
}