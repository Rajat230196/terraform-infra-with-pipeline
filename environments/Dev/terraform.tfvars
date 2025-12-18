rgs = {
  rg1 = {
    name       = "rajat-Rg2"
    location   = "eastus"
    managed_by = "terraform"
    tags = {
      Bussiness = "abc"
    }
  }
  # rg2 = {
  #     name     = "rajat-Rg2"
  #     location = "indiasouthcentral"
  #     managed_by = "local"
  #     tags = {
  #         Bussiness = "def"
  #     }
  # }
  # rg3 = {
  #     name     = "rajat-Rg3"
  #     location = "westus"
  #     managed_by = "locally"
  #     tags = {
  #         Bussiness = "eng"
  #     }
  # }
}
vnet = {
  vn1 = {
    name                = "r-vnet"
    location            = "canadacentral"
    resource_group_name = "rajat-Rg2"
    address_space       = ["10.0.0.0/16"]
    subnet = {
      sn1 = {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.0.0/24"]
      }
      sn2 = {
        name             = "backend-subnet"
        address_prefixes = ["10.0.1.0/24"]
      }

    }
  }
}

Pips = {
  pip1 = {
    name                = "pip-rm"
    resource_group_name = "rajat-Rg2"
    location            = "canadacentral"
    allocation_method   = "Static"

  }

  pip2 = {
    name                = "pip-am"
    resource_group_name = "rajat-Rg2"
    location            = "canadacentral"
    allocation_method   = "Static"
  }
}


rvm = {
  vm1 = {
    nic_name       = "rnic-frontend-vm-01"
    location       = "canadacentral"
    rg_name        = "rajat-Rg2"
    vnet_name      = "r-vnet"
    subnet_name    = "frontend-subnet"
    pip_name       = "pip-rm"
    vm_name        = "frontend-vm"
    size           = "Standard_F2"
    admin_username = "Adminuser"
    admin_password = "Admin@123"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
  vm2 = {
    nic_name       = "rnic-frontend-vm-02"
    location       = "canadacentral"
    rg_name        = "rajat-Rg2"
    vnet_name      = "r-vnet"
    subnet_name    = "backend-subnet"
    pip_name       = "pip-am"
    vm_name        = "backend-vm"
    size           = "Standard_F2"
    admin_username = "Adminuser"
    admin_password = "Admin@123"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}