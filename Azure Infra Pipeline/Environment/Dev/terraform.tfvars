rgs = {
  rg = {
    name     = "dev-rg"
    location = "eastus"
    tags = {
      environment = "dev"
    }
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
    name                 = "vm-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.1.1.0/24"]
  }


  subnet-2 = {
    name                 = "db-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.1.2.0/24"]
  }
}

pips = {
  pip-1 = {
    name                = "vm-public-ip"
    resource_group_name = "dev-rg"
    location            = "eastus"
    allocation_method   = "Static"
    tags = {
      environment = "dev"
    }
  }

  pip-2 = {
    name                = "db-public-ip"
    resource_group_name = "dev-rg"
    location            = "eastus"
    allocation_method   = "Static"
    tags = {
      environment = "dev"
    }
  }
}

nics = {

  nic-1 = {
    name                          = "vm-nic"
    location                      = "eastus"
    resource_group_name           = "dev-rg"
    private_ip_name               = "vm-private-ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "vm-subnet"
    virtual_network_name          = "dev-vnet"
    resource_group_name           = "dev-rg"
    public_ip_name                = "vm-public-ip"
    tags = {
      environment = "dev"
    }
  }

  nic-2 = {
    name                          = "db-nic"
    location                      = "eastus"
    resource_group_name           = "dev-rg"
    private_ip_name               = "db-private-ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "vm-subnet"
    virtual_network_name          = "dev-vnet"
    resource_group_name           = "dev-rg"
    public_ip_name                = "db-public-ip"
    tags = {
      environment = "dev"
    }
  }
}