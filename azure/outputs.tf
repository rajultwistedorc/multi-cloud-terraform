output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.main.name
}

output "vnet_id" {
  description = "Virtual network ID"
  value       = azurerm_virtual_network.main.id
}

output "vm_id" {
  description = "Linux VM resource ID"
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_private_ip" {
  description = "VM private IP"
  value       = azurerm_network_interface.main.private_ip_address
}

output "vm_public_ip" {
  description = "VM public IP (dev only)"
  value       = var.environment == "dev" ? try(azurerm_public_ip.main[0].ip_address, null) : null
}

output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.main.name
}

output "storage_primary_blob_endpoint" {
  description = "Primary blob endpoint"
  value       = azurerm_storage_account.main.primary_blob_endpoint
}

output "sql_server_fqdn" {
  description = "Azure SQL server FQDN"
  value       = azurerm_mssql_server.main.fully_qualified_domain_name
}

output "sql_database_name" {
  description = "Azure SQL database name"
  value       = azurerm_mssql_database.main.name
}

output "ssh_private_key_pem" {
  description = "Generated SSH private key (sensitive)"
  value       = tls_private_key.vm.private_key_pem
  sensitive   = true
}
