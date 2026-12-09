output "resource_group_name" {
  value       = azurerm_resource_group.learning.name
  description = "Created Azure Resource Group."
}

output "resource_group_location" {
  value       = azurerm_resource_group.learning.location
  description = "Azure region of the Resource Group."
}
