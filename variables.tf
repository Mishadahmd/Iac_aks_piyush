variable "rgname" {
  type        = string
  description = "resource group name"

}

variable "location" {
  type    = string
  default = "canadacentral"
}

variable "service_principal_name" {
  type        = string
  description = "Name for the Azure AD Service Principal to create"
}

variable "keyvault_name" {
  type        = string
  description = "Name for the Azure Key Vault to create"
}

variable "SUB_ID" {
  type        = string
  description = "Azure subscription ID (GUID) used for role assignment scope"
}
