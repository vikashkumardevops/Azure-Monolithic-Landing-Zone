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

subnets = {

  subnet-1 = {
    name                 = "VM-Subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.1.1.0/24"]
  }


  subnet-2 = {
    name                 = "DB-Subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.1.2.0/24"]
  }
}