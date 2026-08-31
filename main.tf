resource "azurerm_resource_group" "aks-rg" {
  name     = var.resource_group_name
  location = "eastus"
}

module "Service_Principal" {
  source                 = "./modules/serviceprincipal"
  service_principal_name = var.service_principal_name

  depends_on = [azurerm_resource_group.aks-rg]
}

resource "azurerm_role_assignment" "rolespn" {
  scope                = "/subscriptions/${var.subscription_id}"
  role_definition_name = "Contributor"
  principal_id         = module.Service_Principal.service_principal_objectid

  depends_on = [module.Service_Principal]
}

module "keyvault" {
  source                      = "./modules/kv"
  keyvault_name               = var.keyvault_name
  resource_group_name         = var.resource_group_name
  location                    = var.location
  service_principal_name      = var.service_principal_name
  service_principal_object_id = module.Service_Principal.service_principal_objectid
  service_principal_tenant_id = module.Service_Principal.service_principal_tenant_id

  depends_on = [module.Service_Principal]

}


resource "azurerm_key_vault_secret" "name" {
  name         = module.Service_Principal.client_id
  value        = module.Service_Principal.client_secret
  key_vault_id = module.keyvault.keyvault_id

  depends_on = [module.keyvault]
}

module "aks" {
  source                 = "./modules/aks"
  service_principal_name = module.Service_Principal.service_principal_name
  client_id              = module.Service_Principal.client_id
  client_secret          = module.Service_Principal.client_secret
  location               = var.location
  resource_group_name    = var.resource_group_name

  depends_on = [module.Service_Principal]

}

resource "local_file" "kubeconfig" {
  depends_on = [module.aks]
  filename   = "./kubeconfig"
  content    = module.aks.config
}
