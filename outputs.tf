# Auto-generated producer outputs for DAG wiring (mpaas-ai-module migration).
# Exposes id / name / connection attributes other resources consume.

output "cognitive_account_id" {
  value = azurerm_cognitive_account.cognitive_account.id
}
output "cognitive_account_name" {
  value = azurerm_cognitive_account.cognitive_account.name
}
output "cognitive_account_endpoint" {
  value = azurerm_cognitive_account.cognitive_account.endpoint
}
output "cognitive_account_primary_access_key" {
  value     = azurerm_cognitive_account.cognitive_account.primary_access_key
  sensitive = true
}
output "cognitive_pe_id" {
  value = azurerm_private_endpoint.cognitive_pe.id
}
output "cognitive_pe_name" {
  value = azurerm_private_endpoint.cognitive_pe.name
}
