output "id" {
  description = "The ID of the Function App."
  value       = azurerm_linux_function_app.this.id
}

output "default_hostname" {
  description = "The default hostname associated with the Function App."
  value       = azurerm_linux_function_app.this.default_hostname
}

output "outbound_ip_addresses" {
  description = "The outbound IP addresses of the Function App."
  value       = azurerm_linux_function_app.this.outbound_ip_addresses
}

output "possible_outbound_ip_addresses" {
  description = "The possible outbound IP addresses of the Function App."
  value       = azurerm_linux_function_app.this.possible_outbound_ip_addresses
}

output "identity" {
  description = "The identity block output of the Function App."
  value       = azurerm_linux_function_app.this.identity
}

output "kind" {
  description = "The kind of the Function App."
  value       = azurerm_linux_function_app.this.kind
}

output "site_credential" {
  description = "The site credential block output of the Function App."
  value       = azurerm_linux_function_app.this.site_credential
  sensitive   = true
}
