terraform {
  backend "azurerm" {
    resource_group_name  = "Iac"
    storage_account_name = "iacremotebackend"
    container_name       = "iacremotestate"
    key                  = "demo/terraform.tfstate"
  }
}
