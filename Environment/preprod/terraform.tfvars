rgs = {
  rsg1 = {
    name     = "rg_sumit1"
    location = "centralindia"
  }
  rsg2 = {
    name     = "rg_sumit2"
    location = "centralindia"
  }
}
pips = {
  pip1 = {
    name                = "public_ip1"
    resource_group_name = "rg_sumit1"
    location            = "centralindia"
  }
  pip2 = {
    name                = "public_ip2"
    resource_group_name = "rg_sumit2"
    location            = "centralindia"
  }
}
vnets = {
  vnet1 = {
    name                = "frontend_vnet"
    location            = "centralindia"
    resource_group_name = "rg_sumit1"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "backend_vnet"
    location            = "centralindia"
    resource_group_name = "rg_sumit2"
    address_space       = ["10.2.0.0/16"]
  }
}
subnets = {
  subnet1 = {
    name                 = "frontend_subnet"
    resource_group_name  = "rg_sumit1"
    virtual_network_name = "frontend_vnet"
    address_prefixes     = ["10.0.0.0/24"]
  }
  subnet2 = {
    name                 = "backend_subnet"
    resource_group_name  = "rg_sumit2"
    virtual_network_name = "backend_vnet"
    address_prefixes     = ["10.2.0.0/24"]
  }
}
vms = {
  vm1 = {
    nic-name            = "nic1-frontend"
    location            = "centralindia"
    resource_group_name = "rg_sumit1"
    vm_name             = "frontend_vm"
     admin_username = "courasiyasumit"
    admin_password = "sumit@1234"
     subnet_name         = "frontend_subnet"
    virtual_network_name  = "frontend_vnet"
    public_ip_name      = "public_ip1"

  }
  vm2 = {
    nic-name            = "nic2-backend"
    location            = "centralindia"
    resource_group_name = "rg_sumit2"
    vm_name             = "backend_vm"
     admin_username = "courasiyasumit"
    admin_password = "sumit@1234"
      subnet_name         = "backend_subnet"
    virtual_network_name  = "backend_vnet"
    public_ip_name      = "public_ip2"
  }
}