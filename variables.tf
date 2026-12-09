variable "netapp_volume_bucket_with_server_lookup" {
  description = <<EOT
Map of netapp_volume_bucket_with_server_lookup, attributes below
Required:
    - name
    - netapp_volume_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name             = string
    netapp_volume_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_bucket_with_server_lookup : (
        (length(v.name) >= 3 && length(v.name) <= 63) && (can(regex("^[a-z0-9.\\-]+$", v.name))) && (can(regex("^[a-z0-9]", v.name))) && (can(regex("[a-z0-9]$", v.name))) && (!can(regex("\\.\\.|\\.\\-|\\-\\.", v.name))) && (!can(regex("^\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}$", v.name)))
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; must contain only lowercase letters, numbers, hyphens or periods; must start with a lowercase letter or number; must end with a lowercase letter or number; must not contain consecutive periods or \".-\" / \"-.\" sequences; must not be formatted as an IPv4 address"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

