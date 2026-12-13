variable "location" {
  type    = string
  default = "centralindia"
}

variable "tenant_id" {
  type        = string
  description = "Microsoft Entra ID Tenant UUID."
}

variable "github_org" {
  type    = string
  default = "venuGsingh"
}

variable "github_repo" {
  type    = string
  default = "intelligent-cloud-landing-zone"
}

resource "azurerm_resource_group" "security" {
  name     = "rg-zerotrust-security-prod"
  location = var.location
}

resource "azurerm_key_vault" "enterprise" {
  name                        = "kv-ent-zt-prod-01"
  location                    = azurerm_resource_group.security.location
  resource_group_name         = azurerm_resource_group.security.name
  tenant_id                   = var.tenant_id
  sku_name                    = "premium"
  enable_rbac_authorization   = true
  purge_protection_enabled    = true
  soft_delete_retention_days  = 90
  public_network_access_enabled = false
}
