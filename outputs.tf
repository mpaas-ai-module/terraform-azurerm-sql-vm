output "fqdns" {
  value = {
    for k, v in azurerm_public_ip.sql_vm_public_ip : k => v.fqdn
  }
}

output "internal_fqdns" {
  value = {
    for k, v in azurerm_private_dns_a_record.sql_record : k => v.fqdn
  }
}

output "sql_suffix" {
  value = {
    for k, v in random_string.sql_server_suffix : k => v.result
  }
}

output "sql_passwords" {
  value = {
    for k, v in random_password.sql_password : k => v.result
  }
}

output "vm_ids" {
  value = {
    for k, v in azurerm_virtual_machine.sql_vm : k => v.id
  }
}

output "password_keys" {
  value = [
    for v in var.sql_vms_configuration : "${v.name}-${random_string.sql_server_suffix[v.name].id}"
  ]
}

# ---- Added producer outputs for DAG wiring (mpaas-ai-module migration) ----
output "sql_vm_public_ip_id" {
  value = { for k, v in azurerm_public_ip.sql_vm_public_ip : k => v.id }
}
output "sql_vm_public_ip_name" {
  value = { for k, v in azurerm_public_ip.sql_vm_public_ip : k => v.name }
}
output "sql_vm_public_ip_ip_address" {
  value = { for k, v in azurerm_public_ip.sql_vm_public_ip : k => v.ip_address }
}
output "sql_vm_public_ip_fqdn" {
  value = { for k, v in azurerm_public_ip.sql_vm_public_ip : k => v.fqdn }
}
output "sql_vm_nic_id" {
  value = { for k, v in azurerm_network_interface.sql_vm_nic : k => v.id }
}
output "sql_vm_nic_name" {
  value = { for k, v in azurerm_network_interface.sql_vm_nic : k => v.name }
}
output "sql_vm_nic_private_ip_address" {
  value = { for k, v in azurerm_network_interface.sql_vm_nic : k => v.private_ip_address }
}
output "sql_vm_nsg_id" {
  value = { for k, v in azurerm_network_security_group.sql_vm_nsg : k => v.id }
}
output "sql_vm_nsg_name" {
  value = { for k, v in azurerm_network_security_group.sql_vm_nsg : k => v.name }
}
output "sql_vm_id" {
  value = { for k, v in azurerm_virtual_machine.sql_vm : k => v.id }
}
output "sql_vm_name" {
  value = { for k, v in azurerm_virtual_machine.sql_vm : k => v.name }
}
output "custom_private_dz_id" {
  value = azurerm_private_dns_zone.custom_private_dz[*].id
}
output "custom_private_dz_name" {
  value = azurerm_private_dns_zone.custom_private_dz[*].name
}
output "sql_vms_backup_id" {
  value = azurerm_storage_account.sql_vms_backup[*].id
}
output "sql_vms_backup_name" {
  value = azurerm_storage_account.sql_vms_backup[*].name
}
output "sql_vms_backup_primary_blob_endpoint" {
  value = azurerm_storage_account.sql_vms_backup[*].primary_blob_endpoint
}
output "sql_vms_backup_primary_connection_string" {
  value     = azurerm_storage_account.sql_vms_backup[*].primary_connection_string
  sensitive = true
}
output "sql_vms_backup_primary_access_key" {
  value     = azurerm_storage_account.sql_vms_backup[*].primary_access_key
  sensitive = true
}
output "mssql_vm_manage_id" {
  value = { for k, v in azurerm_mssql_virtual_machine.mssql_vm_manage : k => v.id }
}
