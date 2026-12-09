variable "dx_lags" {
  description = <<EOT
Map of dx_lags, attributes below
Required:
    - connections_bandwidth
    - location
    - name
Optional:
    - connection_id
    - force_destroy
    - provider_name
    - region
    - tags
    - tags_all
EOT

  type = map(object({
    connections_bandwidth = string
    location              = string
    name                  = string
    connection_id         = optional(string)
    force_destroy         = optional(bool)
    provider_name         = optional(string)
    region                = optional(string)
    tags                  = optional(map(string))
    tags_all              = optional(map(string))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dx_lags : (
        contains(["1Gbps", "2Gbps", "5Gbps", "10Gbps", "25Gbps", "100Gbps", "400Gbps", "50Mbps", "100Mbps", "200Mbps", "300Mbps", "400Mbps", "500Mbps"], v.connections_bandwidth)
      )
    ])
    error_message = "must be one of: \"1Gbps\", \"2Gbps\", \"5Gbps\", \"10Gbps\", \"25Gbps\", \"100Gbps\", \"400Gbps\", \"50Mbps\", \"100Mbps\", \"200Mbps\", \"300Mbps\", \"400Mbps\", \"500Mbps\""
  }
}

