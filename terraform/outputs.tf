output "vm_ips" {
  description = "Declared static IPs (source of truth for Ansible inventory)"
  value       = { for k, v in var.vms : k => v.ip_address }
}

output "vm_ips_actual" {
  description = "IPs reported by guest agent (verification only)"
  value       = { for k, v in proxmox_virtual_environment_vm.pam_vms : k => try(v.ipv4_addresses[0][0], null) }
}

output "domain_controller_ip" {
  description = "AD DC placeholder (laptop VM); update after Day 4"
  value       = "192.168.0.216"
}
