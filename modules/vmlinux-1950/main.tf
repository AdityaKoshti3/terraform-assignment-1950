resource "azurerm_availability_set" "linux_avset" {
  name                = "linux-avset-1950"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = var.tags
}

locals {
  vm_names = ["linuxvm1", "linuxvm2", "linuxvm3"]
}

resource "azurerm_public_ip" "linux_pip" {
  for_each            = toset(local.vm_names)
  name                = "${each.value}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku               = "Standard"

  tags = var.tags
}

resource "azurerm_network_interface" "linux_nic" {
  for_each            = toset(local.vm_names)
  name                = "${each.value}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[each.key].id
  }

  tags = var.tags
}

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each            = toset(local.vm_names)
  name                = each.value
  resource_group_name = var.resource_group_name
  location            = var.location
  size = "Standard_D2s_v3"
  admin_username      = "azureuser"

  network_interface_ids = [
    azurerm_network_interface.linux_nic[each.key].id
  ]

  availability_set_id = azurerm_availability_set.linux_avset.id

  admin_password = "Password1234!"
  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "OpenLogic"
    offer     = "CentOS"
    sku       = "8_2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  tags = var.tags
}

resource "azurerm_virtual_machine_extension" "network_watcher" {
  for_each = azurerm_linux_virtual_machine.linux_vm

  name                 = "${each.key}-networkwatcher"
  virtual_machine_id   = each.value.id
  publisher            = "Microsoft.Azure.NetworkWatcher"
  type                 = "NetworkWatcherAgentLinux"
  type_handler_version = "1.4"
}

#resource "azurerm_virtual_machine_extension" "azure_monitor" {
#  for_each = azurerm_linux_virtual_machine.linux_vm
#
#  name                 = "${each.key}-azuremonitor"
#  virtual_machine_id   = each.value.id
#  publisher            = "Microsoft.Azure.Monitor"
#  type                 = "AzureMonitorLinuxAgent"
#  type_handler_version = "1.10"
#}

resource "null_resource" "display_hostnames" {
  for_each = azurerm_linux_virtual_machine.linux_vm

  provisioner "local-exec" {
    command = "echo ${each.value.name}"
  }
}