resource "azurerm_cognitive_account" "cognitive_account" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  kind                = var.kind
  sku_name            = var.sku_name

  public_network_access_enabled = var.public_network_access_enabled

  custom_subdomain_name = var.name
}

resource "azurerm_private_endpoint" "cognitive_pe" {
  name                = "${var.name}-pe"
  location            = var.pelocation
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.name}-psc"
    private_connection_resource_id = azurerm_cognitive_account.cognitive_account.id
    is_manual_connection           = var.is_manual_connection
    subresource_names              = ["account"]
  }
  private_dns_zone_group {
    name                 = "${var.name}-dnszone"
    private_dns_zone_ids = var.private_dns_zone_ids
  }
  lifecycle {
    ignore_changes = [
      tags,
    ]
  }
}
