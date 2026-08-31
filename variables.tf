variable "subscription_id" {
  type    = string
  default = "91dcf327-28bf-4b8d-aaca-e04dc624aa88"
}

variable "resource_group_name" {
  type        = string
  description = "resource group name"

}

variable "location" {
  type    = string
  default = "eastus"
}

variable "service_principal_name" {
  type = string
}

variable "keyvault_name" {
  type = string
}