rgs = {
  rg = {

    name     = "rg-vm"
    location = "centralindia"
  }

   rg1 = {

    name     = "rg1-vm"
    location = "centralindia"
  }
}

vnet = {
  vnet = {

    location             = "centralindia"
    resource_group_name  = "rg-vm"
    virtual_network_name = "vnet"
    address_space        = ["10.0.0.0/16"]
  }
}

snet = {
  snet1 = {
    name                 = "snet1"
    resource_group_name  = "rg-vm"
    virtual_network_name = "vnet"
    address_prefixes     = ["10.0.0.0/24"]
  }
  snet2 = {
    name                 = "snet2"
    resource_group_name  = "rg-vm"
    virtual_network_name = "vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}


vms = {
  vm1 = {
    nicname              = "nic1"
    location             = "centralindia"
    virtual_network_name = "vnet"
    resource_group_name  = "rg-vm"
    size                 = "Standard_D2ls_v5"
    admin_username       = "devops"
    admin_password       = "devops@1234"
    snetname             = "snet1"
    vmname = "vm1"

  }
  vm2 = {
    nicname              = "nic2"
    location             = "centralindia"
    virtual_network_name = "vnet"
    resource_group_name  = "rg-vm"
    size                 = "Standard_D2ls_v5"
    admin_username       = "devops"
    admin_password       = "devops@1234"
    snetname             = "snet2"
     vmname = "vm2"

  }
}
