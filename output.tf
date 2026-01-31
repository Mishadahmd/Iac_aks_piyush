output "resource_group_name" {
  value = azurerm_resource_group.rg1.name
}

output "client_id" {
  description = "The application id of AzureAD application created."
  value       = module.ServicePrincipal.client_id
}

output "client_secret" {
  description = "Password for service principal."
  value       = module.ServicePrincipal.client_secret
  sensitive = true

}

output "kubeconfig_path" {
  description = "Path to the written kubeconfig file"
  value       = local_file.kubeconfig.filename
}

output "keyvault_id" {
  description = "ID of the created Key Vault"
  value       = module.keyvault.keyvault_id
}

output "aks_cluster_name" {
  description = "Name of the AKS cluster (if exported by the aks module)"
  value       = try(module.aks.cluster_name, module.aks.name, null)
}
