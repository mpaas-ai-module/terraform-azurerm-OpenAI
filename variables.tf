variable "name" {
  type        = string
  description = "Name of the Azure Cognitive Services account."
}

variable "location" {
  type        = string
  description = "Azure region where the Cognitive Services account and private endpoint will be created."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the existing Resource Group where resources will be deployed."
}

variable "kind" {
  type        = string
  description = "Type of Cognitive Service (e.g., CognitiveServices, FormRecognizer, OpenAI, etc.)."
}

variable "sku_name" {
  type        = string
  description = "SKU tier for the Cognitive Services instance (e.g., S0, S1, F0)."
}
variable "pelocation" {
  type        = string
  description = "SKU tier for the Cognitive Services instance (e.g., S0, S1, F0)."
}
variable "private_endpoint_subnet_id" {
  type        = string
  description = "ID of the existing subnet where the private endpoint will be created."
}

variable "private_dns_zone_ids" {
  type        = list(string)
  description = "ID of the existing Private DNS Zone for privatelink.cognitiveservices.azure.com."
}

variable "public_network_access_enabled" {
  type        = bool
  default     = false
  description = "Enable or disable public network access for the Cognitive Services account. Recommended: false."
}

variable "is_manual_connection" {
  type        = bool
  default     = false
  description = "Indicates whether the private endpoint connection requires manual approval. Should remain false for automatic connections."
}