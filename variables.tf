variable "pools" {
  description = "Map of resource pools to create"
  type = map(object({
    comment = optional(string, "Terraform managed pool")
  }))
  default = {}

  validation {
    condition = alltrue([
      for pool_id in keys(var.pools) : can(regex("^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$", pool_id))
    ])
    error_message = "Pool IDs must be 1-64 characters, start with a letter or digit, and contain only letters, digits, hyphens, and underscores."
  }
}

variable "environment" {
  description = "Environment name for resource tagging"
  type        = string
  default     = "homelab"
}
