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

vms = {

  vm-1 = {
    name                            = "dev-app-vm"
    nic_name                        = "vm-nic"
    resource_group_name             = "dev-rg"
    location                        = "eastus"
    size                            = "Standard_D2als_v6"
    admin_username                  = "adminuser"
    admin_password                  = "azurevmtest@123"
    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "ubuntu-24_04-lts"
    sku                             = "server"
    version                         = "latest"
    tags = {
      environment = "dev"
    }
  }

  vm-2 = {
    name                            = "dev-db-vm"
    nic_name                        = "db-nic"
    resource_group_name             = "dev-rg"
    location                        = "eastus"
    size                            = "Standard_D2als_v6"
    admin_username                  = "adminuser"
    admin_password                  = "azurevmtest@123"
    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "ubuntu-24_04-lts"
    sku                             = "server"
    version                         = "latest"
    tags = {
      environment = "dev"
    }
  }

}


nsgs = {

  nsg-1 = {
    name                       = "app-vm-nsg"
    nic_name                   = "vm-nic"
    location                   = "eastus"
    resource_group_name        = "dev-rg"
    rule_name                  = "ssh-ingress"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"

    tags = {
      environment = "dev"
    }
  }

  nsg-2 = {
    name                       = "db-vm-nsg"
    nic_name                   = "db-nic"
    location                   = "eastus"
    resource_group_name        = "dev-rg"
    rule_name                  = "postgres-ingress"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "5432"
    source_address_prefix      = "*"
    destination_address_prefix = "*"

    tags = {
      environment = "dev"
    }
  }

}
