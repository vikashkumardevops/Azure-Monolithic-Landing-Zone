rgs = {
  rg = {
    name     = "dev-rg"
    location = "eastus"
  }
}

vnets = {
  vnet = {
    name                = "dev-vnet"
    location            = "eastus"
    resource_group_name = "dev-rg"
    address_space       = ["10.1.0.0/16"]
  }
}