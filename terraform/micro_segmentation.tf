resource "azurerm_network_security_group" "app_tier_zero_trust" {
  name                = "nsg-app-tier-zerotrust"
  location            = azurerm_resource_group.security.location
  resource_group_name = azurerm_resource_group.security.name

  security_rule {
    name                       = "AllowHttpsFromGateway"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "10.0.1.0/24"
    destination_address_prefix = "10.10.1.0/24"
  }

  security_rule {
    name                       = "DenyAllInboundDefault"
    priority                   = 4096
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
