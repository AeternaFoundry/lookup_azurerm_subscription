variable "subscription_lookup" {
  description = <<EOT
Map of subscription_lookup, attributes below
Optional:
    - subscription_id
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    subscription_id = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

