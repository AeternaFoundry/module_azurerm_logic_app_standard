variable "logic_app_standards" {
  description = <<EOT
Map of logic_app_standards, attributes below
Required:
    - app_service_plan_id
    - location
    - name
    - resource_group_name
Optional:
    - app_settings
    - bundle_version
    - client_affinity_enabled
    - client_certificate_mode
    - enabled
    - ftp_publish_basic_authentication_enabled
    - https_only
    - key_vault_reference_identity_id
    - public_network_access
    - scm_publish_basic_authentication_enabled
    - storage_account_access_key
    - storage_account_access_key_key_vault_id (with storage_account_access_key_key_vault_secret_name, reads storage_account_access_key from Key Vault instead)
    - storage_account_access_key_key_vault_secret_name (with storage_account_access_key_key_vault_id, reads storage_account_access_key from Key Vault instead)
    - storage_account_name
    - storage_account_share_name
    - storage_key_vault_secret_id
    - tags
    - use_extension_bundle
    - version
    - virtual_network_subnet_id
    - vnet_content_share_enabled
    - connection_string (block):
        - name (required)
        - type (required)
        - value (required)
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - site_config (block):
        - always_on (optional)
        - app_scale_limit (optional)
        - cors (optional, block):
            - allowed_origins (optional)
            - support_credentials (optional)
        - dotnet_framework_version (optional)
        - elastic_instance_minimum (optional)
        - ftps_state (optional)
        - health_check_path (optional)
        - http2_enabled (optional)
        - ip_restriction (optional, block):
            - action (optional)
            - description (optional)
            - headers (optional, block):
                - x_azure_fdid (optional)
                - x_fd_health_probe (optional)
                - x_forwarded_for (optional)
                - x_forwarded_host (optional)
            - ip_address (optional)
            - name (optional)
            - priority (optional)
            - service_tag (optional)
            - virtual_network_subnet_id (optional)
        - ip_restriction_default_action (optional)
        - linux_fx_version (optional)
        - min_tls_version (optional)
        - pre_warmed_instance_count (optional)
        - runtime_scale_monitoring_enabled (optional)
        - scm_ip_restriction (optional, block):
            - action (optional)
            - description (optional)
            - headers (optional, block):
                - x_azure_fdid (optional)
                - x_fd_health_probe (optional)
                - x_forwarded_for (optional)
                - x_forwarded_host (optional)
            - ip_address (optional)
            - name (optional)
            - priority (optional)
            - service_tag (optional)
            - virtual_network_subnet_id (optional)
        - scm_ip_restriction_default_action (optional)
        - scm_min_tls_version (optional)
        - scm_type (optional)
        - scm_use_main_ip_restriction (optional)
        - use_32_bit_worker_process (optional)
        - vnet_route_all_enabled (optional)
        - websockets_enabled (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    app_service_plan_id                              = string
    location                                         = string
    name                                             = string
    resource_group_name                              = string
    app_settings                                     = optional(map(string))
    bundle_version                                   = optional(string)
    client_affinity_enabled                          = optional(bool)
    client_certificate_mode                          = optional(string)
    enabled                                          = optional(bool)
    ftp_publish_basic_authentication_enabled         = optional(bool)
    https_only                                       = optional(bool)
    key_vault_reference_identity_id                  = optional(string)
    public_network_access                            = optional(string)
    scm_publish_basic_authentication_enabled         = optional(bool)
    storage_account_access_key                       = optional(string)
    storage_account_access_key_key_vault_id          = optional(string)
    storage_account_access_key_key_vault_secret_name = optional(string)
    storage_account_name                             = optional(string)
    storage_account_share_name                       = optional(string)
    storage_key_vault_secret_id                      = optional(string)
    tags                                             = optional(map(string))
    use_extension_bundle                             = optional(bool)
    version                                          = optional(string)
    virtual_network_subnet_id                        = optional(string)
    vnet_content_share_enabled                       = optional(bool)
    connection_string = optional(list(object({
      name  = string
      type  = string
      value = string
    })))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    site_config = optional(object({
      always_on       = optional(bool)
      app_scale_limit = optional(number)
      cors = optional(object({
        allowed_origins     = optional(set(string))
        support_credentials = optional(bool)
      }))
      dotnet_framework_version = optional(string)
      elastic_instance_minimum = optional(number)
      ftps_state               = optional(string)
      health_check_path        = optional(string)
      http2_enabled            = optional(bool)
      ip_restriction = optional(list(object({
        action      = optional(string)
        description = optional(string)
        headers = optional(list(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        })))
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
      })))
      ip_restriction_default_action    = optional(string)
      linux_fx_version                 = optional(string)
      min_tls_version                  = optional(string)
      pre_warmed_instance_count        = optional(number)
      runtime_scale_monitoring_enabled = optional(bool)
      scm_ip_restriction = optional(list(object({
        action      = optional(string)
        description = optional(string)
        headers = optional(list(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        })))
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
      })))
      scm_ip_restriction_default_action = optional(string)
      scm_min_tls_version               = optional(string)
      scm_type                          = optional(string)
      scm_use_main_ip_restriction       = optional(bool)
      use_32_bit_worker_process         = optional(bool)
      vnet_route_all_enabled            = optional(bool)
      websockets_enabled                = optional(bool)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        (v.storage_account_access_key_key_vault_id == null) == (v.storage_account_access_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both storage_account_access_key_key_vault_id and storage_account_access_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        can(regex("^[0-9a-zA-Z-]{1,60}$", v.name))
      )
    ])
    error_message = "[from validate.LogicAppStandardName: must match ^[0-9a-zA-Z-]{1,60}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        can(regex("^(/[^/]+/[^/]+)+$", v.app_service_plan_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.client_certificate_mode == null || (contains(["Optional", "OptionalInteractiveUser", "Required"], v.client_certificate_mode))
      )
    ])
    error_message = "must be one of: \"Optional\", \"OptionalInteractiveUser\", \"Required\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ftps_state == null || (contains(["AllAllowed", "Disabled", "FtpsOnly"], v.site_config.ftps_state)))
      )
    ])
    error_message = "must be one of: \"AllAllowed\", \"Disabled\", \"FtpsOnly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.service_tag == null || (length(item.service_tag) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.virtual_network_subnet_id))))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.name == null || (length(item.name) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.priority == null || (item.priority >= 1 && item.priority <= 2147483647))]))
      )
    ])
    error_message = "must be between 1 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.action == null || (contains(["Allow", "Deny"], item.action)))]))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_azure_fdid == null || (alltrue([for x in item.x_azure_fdid : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))])))]))]))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_fd_health_probe == null || (alltrue([for x in item.x_fd_health_probe : contains(["1"], x)])))]))]))
      )
    ])
    error_message = "must be one of: \"1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.description == null || (length(item.description) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.min_tls_version == null || (contains(["1.2", "1.3"], v.site_config.min_tls_version)))
      )
    ])
    error_message = "must be one of: \"1.2\", \"1.3\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.pre_warmed_instance_count == null || (v.site_config.pre_warmed_instance_count >= 0 && v.site_config.pre_warmed_instance_count <= 20))
      )
    ])
    error_message = "must be between 0 and 20"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.service_tag == null || (length(item.service_tag) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.virtual_network_subnet_id))))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.name == null || (length(item.name) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.priority == null || (item.priority >= 1 && item.priority <= 2147483647))]))
      )
    ])
    error_message = "must be between 1 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.action == null || (contains(["Allow", "Deny"], item.action)))]))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_azure_fdid == null || (alltrue([for x in item.x_azure_fdid : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))])))]))]))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_fd_health_probe == null || (alltrue([for x in item.x_fd_health_probe : contains(["1"], x)])))]))]))
      )
    ])
    error_message = "must be one of: \"1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.description == null || (length(item.description) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_ip_restriction_default_action == null || (contains(["Allow", "Deny"], v.site_config.scm_ip_restriction_default_action)))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_min_tls_version == null || (contains(["1.2", "1.3"], v.site_config.scm_min_tls_version)))
      )
    ])
    error_message = "must be one of: \"1.2\", \"1.3\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.scm_type == null || (contains(["BitbucketGit", "BitbucketHg", "CodePlexGit", "CodePlexHg", "Dropbox", "ExternalGit", "ExternalHg", "GitHub", "LocalGit", "None", "OneDrive", "Tfs", "VSO", "VSTSRM"], v.site_config.scm_type)))
      )
    ])
    error_message = "must be one of: \"BitbucketGit\", \"BitbucketHg\", \"CodePlexGit\", \"CodePlexHg\", \"Dropbox\", \"ExternalGit\", \"ExternalHg\", \"GitHub\", \"LocalGit\", \"None\", \"OneDrive\", \"Tfs\", \"VSO\", \"VSTSRM\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.elastic_instance_minimum == null || (v.site_config.elastic_instance_minimum >= 0 && v.site_config.elastic_instance_minimum <= 20))
      )
    ])
    error_message = "must be between 0 and 20"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.app_scale_limit == null || (v.site_config.app_scale_limit >= 0))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.dotnet_framework_version == null || (contains(["v4.0", "v5.0", "v6.0", "v8.0", "v10.0"], v.site_config.dotnet_framework_version)))
      )
    ])
    error_message = "must be one of: \"v4.0\", \"v5.0\", \"v6.0\", \"v8.0\", \"v10.0\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.site_config == null || (v.site_config.ip_restriction_default_action == null || (contains(["Allow", "Deny"], v.site_config.ip_restriction_default_action)))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.connection_string == null || alltrue([for item in v.connection_string : (contains(["ApiHub", "Custom", "DocDb", "EventHub", "MySql", "NotificationHub", "PostgreSQL", "RedisCache", "SQLAzure", "SQLServer", "ServiceBus"], item.type))])
      )
    ])
    error_message = "must be one of: \"ApiHub\", \"Custom\", \"DocDb\", \"EventHub\", \"MySql\", \"NotificationHub\", \"PostgreSQL\", \"RedisCache\", \"SQLAzure\", \"SQLServer\", \"ServiceBus\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.storage_account_name == null || (can(regex("\\A([a-z0-9]{3,24})\\z", v.storage_account_name)))
      )
    ])
    error_message = "can only consist of lowercase letters and numbers, and must be between 3 and 24 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.key_vault_reference_identity_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.key_vault_reference_identity_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.public_network_access == null || (contains(["Enabled", "Disabled"], v.public_network_access))
      )
    ])
    error_message = "must be one of: \"Enabled\", \"Disabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_network_subnet_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_standards : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 12 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

