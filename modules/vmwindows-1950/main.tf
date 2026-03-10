resource "azurerm_availability_set" "windows_avset" {
  name                = "1950-windows-avset"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_public_ip" "windows_pip" {
  count               = 1
  name                = "windowsvm-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = var.tags
}

resource "azurerm_network_interface" "windows_nic" {
  count               = 1
  name                = "windowsvm-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.windows_pip[count.index].id
  }

  tags = var.tags
}

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count               = 1
  name                = "windowsvm1950"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_D2s_v3"

  admin_username = "azureuser"
  admin_password = "Password1234!"

  network_interface_ids = [
    azurerm_network_interface.windows_nic[count.index].id
  ]

  availability_set_id = azurerm_availability_set.windows_avset.id

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  tags = var.tags
}

resource "azurerm_virtual_machine_extension" "antimalware" {
  name                 = "antimalware"
  count = 1
  virtual_machine_id = azurerm_windows_virtual_machine.windows_vm[count.index].id
  publisher            = "Microsoft.Azure.Security"
  type                 = "IaaSAntimalware"
  type_handler_version = "1.5"
}