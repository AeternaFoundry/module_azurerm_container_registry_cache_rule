variable "container_registry_cache_rules" {
  description = <<EOT
Map of container_registry_cache_rules, attributes below
Required:
    - container_registry_id
    - name
    - source_repo
    - target_repo
Optional:
    - credential_set_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_registry_id = string
    name                  = string
    source_repo           = string
    target_repo           = string
    credential_set_id     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_registry_cache_rules : (
        (can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", v.name))) && (length(v.name) >= 5 && length(v.name) <= 49)
      )
    ])
    error_message = "all of: alpha numeric characters optionally separated by '-' only are allowed; must be between 5 and 49 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_cache_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_registry_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_cache_rules : (
        v.credential_set_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.credential_set_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

