variable "virtual_hub_ips" {
  description = <<EOT
Map of virtual_hub_ips, attributes below
Required:
    - name
    - public_ip_address_id
    - subnet_id
    - virtual_hub_id
Optional:
    - private_ip_address
    - private_ip_allocation_method
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                         = string
    public_ip_address_id         = string
    subnet_id                    = string
    virtual_hub_id               = string
    private_ip_address           = optional(string)
    private_ip_allocation_method = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_ips : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_ips : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_hub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_ips : (
        can(regex("^(/[^/]+/[^/]+)+$", v.public_ip_address_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_ips : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_hub_ips : (
        v.private_ip_allocation_method == null || (contains(["Dynamic", "Static"], v.private_ip_allocation_method))
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Static\""
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

