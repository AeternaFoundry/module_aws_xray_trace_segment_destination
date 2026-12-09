variable "xray_trace_segment_destinations" {
  description = <<EOT
Map of xray_trace_segment_destinations, attributes below
Required:
    - destination
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    destination = string
    region      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
}

