output "linux_vm_hostnames" {
  value = module.vmlinux.linux_hostnames
}

output "windows_vm_name" {
  value = module.vmwindows.windows_vm_name
}

output "vnet_name" {
  value = module.network.vnet_name
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "datadisk_names" {
  value = module.datadisk.datadisk_names
}

output "load_balancer_name" {
  value = module.loadbalancer.load_balancer_name
}

output "postgresql_server" {
  value = module.database.postgresql_server_name
}