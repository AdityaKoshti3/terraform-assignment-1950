module "rgroup" {
  source              = "./modules/rgroup-1950"
  resource_group_name = "1950-RG"
  location            = "East US"

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "network" {
  source              = "./modules/network-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "East US"

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "common" {
  source              = "./modules/common-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "East US"

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "vmlinux" {
  source              = "./modules/vmlinux-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "East US"
  subnet_id = module.network.subnet_id
  storage_account_uri = module.common.storage_account_uri

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "vmwindows" {
  source              = "./modules/vmwindows-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "eastus"
  subnet_id           = module.network.subnet_id

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "datadisk" {
  source              = "./modules/datadisk-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "eastus"

  vm_ids = concat(
    values(module.vmlinux.vm_ids),
    module.vmwindows.vm_ids
  )
}

module "loadbalancer" {
  source              = "./modules/loadbalancer-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "eastus"

  nic_ids = values(module.vmlinux.nic_ids)
}

module "database" {
  source              = "./modules/database-1950"
  resource_group_name = module.rgroup.resource_group_name
  location            = "eastus"

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "aditya.koshti"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}