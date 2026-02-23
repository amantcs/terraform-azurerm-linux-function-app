resource "azurerm_application_insights" "this" {
  count = var.application_insights_enabled && var.application_insights_key == null && var.application_insights_connection_string == null ? 1 : 0

  name                = "${var.name}-appinsights"
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  tags                = var.tags
}

locals {
  app_insights_connection_string = var.application_insights_enabled ? (
    var.application_insights_connection_string != null ? var.application_insights_connection_string : (
      length(azurerm_application_insights.this) > 0 ? azurerm_application_insights.this[0].connection_string : null
    )
  ) : null

  app_insights_key = var.application_insights_enabled ? (
    var.application_insights_key != null ? var.application_insights_key : (
      length(azurerm_application_insights.this) > 0 ? azurerm_application_insights.this[0].instrumentation_key : null
    )
  ) : null

  default_app_settings = var.application_insights_enabled ? {
    "APPINSIGHTS_INSTRUMENTATIONKEY"        = local.app_insights_key
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = local.app_insights_connection_string
  } : {}
}

resource "azurerm_linux_function_app" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  service_plan_id            = var.service_plan_id
  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key

  app_settings = merge(local.default_app_settings, var.app_settings)

  site_config {
    always_on                = lookup(var.site_config, "always_on", false)
    app_scale_limit          = lookup(var.site_config, "app_scale_limit", null)
    elastic_instance_minimum = lookup(var.site_config, "elastic_instance_minimum", null)
    ftps_state               = lookup(var.site_config, "ftps_state", "Disabled")
    health_check_path        = lookup(var.site_config, "health_check_path", null)
    http2_enabled            = lookup(var.site_config, "http2_enabled", false)
    runtime_scale_monitoring_enabled = lookup(var.site_config, "runtime_scale_monitoring_enabled", null)
    use_32_bit_worker        = lookup(var.site_config, "use_32_bit_worker", false)
    vnet_route_all_enabled   = lookup(var.site_config, "vnet_route_all_enabled", false)

    dynamic "application_stack" {
      for_each = lookup(var.site_config, "application_stack", null) != null ? [var.site_config.application_stack] : []
      content {
        dotnet_version              = lookup(application_stack.value, "dotnet_version", null)
        use_dotnet_isolated_runtime = lookup(application_stack.value, "use_dotnet_isolated_runtime", null)
        java_version                = lookup(application_stack.value, "java_version", null)
        node_version                = lookup(application_stack.value, "node_version", null)
        python_version              = lookup(application_stack.value, "python_version", null)
        powershell_core_version     = lookup(application_stack.value, "powershell_core_version", null)

        dynamic "docker" {
          for_each = lookup(application_stack.value, "docker", null) != null ? [application_stack.value.docker] : []
          content {
            image_name        = lookup(docker.value, "image_name", null)
            image_tag         = lookup(docker.value, "image_tag", null)
            registry_url      = lookup(docker.value, "registry_url", null)
            registry_username = lookup(docker.value, "registry_username", null)
            registry_password = lookup(docker.value, "registry_password", null)
          }
        }
      }
    }

    dynamic "cors" {
      for_each = lookup(var.site_config, "cors", null) != null ? [var.site_config.cors] : []
      content {
        allowed_origins     = lookup(cors.value, "allowed_origins", [])
        support_credentials = lookup(cors.value, "support_credentials", false)
      }
    }

    dynamic "ip_restriction" {
        for_each = lookup(var.site_config, "ip_restriction", [])
        content {
            ip_address = lookup(ip_restriction.value, "ip_address", null)
            service_tag = lookup(ip_restriction.value, "service_tag", null)
            virtual_network_subnet_id = lookup(ip_restriction.value, "virtual_network_subnet_id", null)
            name = lookup(ip_restriction.value, "name", null)
            priority = lookup(ip_restriction.value, "priority", null)
            action = lookup(ip_restriction.value, "action", null)

            dynamic "headers" {
              for_each = lookup(ip_restriction.value, "headers", null) != null ? [ip_restriction.value.headers] : []
              content {
                x_azure_fdid      = lookup(headers.value, "x_azure_fdid", null)
                x_fd_health_probe = lookup(headers.value, "x_fd_health_probe", null)
                x_forwarded_for   = lookup(headers.value, "x_forwarded_for", null)
                x_forwarded_host  = lookup(headers.value, "x_forwarded_host", null)
              }
            }
        }
    }
  }

  identity {
    type         = var.identity.type
    identity_ids = var.identity.identity_ids
  }

  tags = var.tags

  https_only              = var.https_only
  builtin_logging_enabled = var.builtin_logging_enabled
  client_certificate_mode = var.client_certificate_mode
}
