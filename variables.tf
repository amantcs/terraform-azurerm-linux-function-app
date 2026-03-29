variable "resource_group_name" {
  description = "The name of the resource group in which to create the Function App."
  type        = string
}

variable "location" {
  description = "The Azure region where the Function App should be created."
  type        = string
}

variable "name" {
  description = "The name of the Function App."
  type        = string
}

variable "service_plan_id" {
  description = "The ID of the App Service Plan within which to create this Function App."
  type        = string
}

variable "storage_account_name" {
  description = "The name of the backend storage account to use."
  type        = string
}

variable "storage_account_access_key" {
  description = "The access key for the backend storage account."
  type        = string
  sensitive   = true
}

variable "app_settings" {
  description = "A map of application settings to be defined on the Function App."
  type        = map(string)
  default     = {}
}

variable "site_config" {
  description = "A block for configuring the Function App's site configuration."
  type        = any
  default     = {}
}

variable "identity" {
  description = "A block for configuring the Function App's identity."
  type = object({
    type = string
    identity_ids = optional(list(string))
  })
  default = {
    type = "SystemAssigned"
  }
}

variable "tags" {
  description = "A map of tags to assign to the Function App."
  type        = map(string)
  default     = {}
}

variable "application_insights_enabled" {
  description = "Enable Application Insights for the Function App."
  type        = bool
  default     = true
}

variable "application_insights_key" {
  description = "The Instrumentation Key for Application Insights. If not provided and `application_insights_enabled` is true, a new Application Insights resource will be created."
  type        = string
  default     = null
}

variable "application_insights_connection_string" {
  description = "The Connection String for Application Insights. If not provided and `application_insights_enabled` is true, a new Application Insights resource will be created."
  type        = string
  default     = null
}

variable "https_only" {
  description = "Should the Function App only be accessible over HTTPS?"
  type        = bool
  default     = true
}

variable "builtin_logging_enabled" {
  description = "Should the built-in logging be enabled?"
  type        = bool
  default     = true
}

variable "client_certificate_mode" {
  description = "The mode of the Function App's client certificate requirement."
  type        = string
  default     = "Optional"
}
