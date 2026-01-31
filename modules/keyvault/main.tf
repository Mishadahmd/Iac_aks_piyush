data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  name                       = var.keyvault_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  enabled_for_disk_encryption = true
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  purge_protection_enabled    = false
  sku_name                   = "premium"
  soft_delete_retention_days = 7
  enable_rbac_authorization = true
 
}

# Grant the Service Principal permission to read/write secrets
resource "azurerm_role_assignment" "sp_keyvault_access" {
  scope              = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id       = var.service_principal_object_id
}

