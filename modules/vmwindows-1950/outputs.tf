output "windows_vm_name" {
  value = azurerm_windows_virtual_machine.windows_vm[0].name
}

output "vm_ids" {
  value = [
    for vm in azurerm_windows_virtual_machine.windows_vm :
    vm.id
  ]
}