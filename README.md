# terraform-azurerm-linux-function-app

Terraform module to create an Azure Linux Function App.

## Usage

```hcl
module "linux_function_app" {
  source = "git::https://github.com/amantcs/terraform-azurerm-linux-function-app.git?ref=main"

  name                = "example-function-app"
  resource_group_name = "example-resource-group"
  location            = "East US"

  service_plan_id            = "/subscriptions/.../resourceGroups/.../providers/Microsoft.Web/serverfarms/example-plan"
  storage_account_name       = "examplestorage"
  storage_account_access_key = "..."

  site_config = {
    always_on = true
    application_stack = {
      python_version = "3.9"
    }
  }

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME" = "python"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `resource_group_name` | The name of the resource group in which to create the Function App. | `string` | n/a | yes |
| `location` | The Azure region where the Function App should be created. | `string` | n/a | yes |
| `name` | The name of the Function App. | `string` | n/a | yes |
| `service_plan_id` | The ID of the App Service Plan within which to create this Function App. | `string` | n/a | yes |
| `storage_account_name` | The name of the backend storage account to use. | `string` | n/a | yes |
| `storage_account_access_key` | The access key for the backend storage account. | `string` | n/a | yes |
| `app_settings` | A map of application settings to be defined on the Function App. | `map(string)` | `{}` | no |
| `site_config` | A block for configuring the Function App's site configuration. | `any` | `{}` | no |
| `identity` | A block for configuring the Function App's identity. | `object` | `{ type = "SystemAssigned" }` | no |
| `tags` | A map of tags to assign to the Function App. | `map(string)` | `{}` | no |
| `application_insights_enabled` | Enable Application Insights for the Function App. | `bool` | `true` | no |
| `application_insights_key` | The Instrumentation Key for Application Insights. | `string` | `null` | no |
| `application_insights_connection_string` | The Connection String for Application Insights. | `string` | `null` | no |
| `https_only` | Should the Function App only be accessible over HTTPS? | `bool` | `true` | no |
| `builtin_logging_enabled` | Should the built-in logging be enabled? | `bool` | `true` | no |
| `client_certificate_mode` | The mode of the Function App's client certificate requirement. | `string` | `"Optional"` | no |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Function App. |
| `default_hostname` | The default hostname associated with the Function App. |
| `outbound_ip_addresses` | The outbound IP addresses of the Function App. |
| `possible_outbound_ip_addresses` | The possible outbound IP addresses of the Function App. |
| `identity` | The identity block output of the Function App. |
| `kind` | The kind of the Function App. |
| `site_credential` | The site credential block output of the Function App. |
