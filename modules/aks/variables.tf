variable "location" {

}
 variable "resource_group_name" {}

variable "service_principal_name" {
  type = string
}

/* SSH public key removed — generated inside module using tls_private_key */

variable "client_id" {}
variable "client_secret" {
  type = string
  sensitive = true
}