output "vm_name" {
  description = "Name of the Virtual Machine"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "vm_private_ip" {
  description = "Private IP Address of the VM"
  value       = azurerm_network_interface.nic.private_ip_address
}
