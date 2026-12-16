variable "mysql_flexible_server_active_directory_administrators" {
  description = <<EOT
Map of mysql_flexible_server_active_directory_administrators, attributes below
Required:
    - identity_id
    - login
    - object_id
    - server_id
    - tenant_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    identity_id = string
    login       = string
    object_id   = string
    server_id   = string
    tenant_id   = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_active_directory_administrators : (
        can(regex("^(/[^/]+/[^/]+)+$", v.server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_active_directory_administrators : (
        can(regex("^(/[^/]+/[^/]+)+$", v.identity_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_active_directory_administrators : (
        length(v.login) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_active_directory_administrators : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.object_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mysql_flexible_server_active_directory_administrators : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
}

