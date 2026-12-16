variable "search_shared_private_link_services" {
  description = <<EOT
Map of search_shared_private_link_services, attributes below
Required:
    - name
    - search_service_id
    - subresource_name
    - target_resource_id
Optional:
    - request_message
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name               = string
    search_service_id  = string
    subresource_name   = string
    target_resource_id = string
    request_message    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.search_shared_private_link_services : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.search_shared_private_link_services : (
        can(regex("^(/[^/]+/[^/]+)+$", v.search_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.search_shared_private_link_services : (
        can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.search_shared_private_link_services : (
        v.request_message == null || (length(v.request_message) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

