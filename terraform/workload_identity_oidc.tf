resource "azurerm_user_assigned_identity" "cicd_oidc" {
  name                = "id-github-oidc-deployer"
  location            = azurerm_resource_group.security.location
  resource_group_name = azurerm_resource_group.security.name
}

resource "azurerm_federated_identity_credential" "github_main" {
  name                = "fed-github-main"
  resource_group_name = azurerm_resource_group.security.name
  audience            = ["api://AzureADTokenExchange"]
  issuer              = "https://token.actions.githubusercontent.com"
  parent_id           = azurerm_user_assigned_identity.cicd_oidc.id
  subject             = "repo:${var.github_org}/${var.github_repo}:ref:refs/heads/main"
}
