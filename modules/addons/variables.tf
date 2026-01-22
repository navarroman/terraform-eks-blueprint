variable "region" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "oidc_provider_arn" {
  type = string
}

variable "oidc_issuer_url" {
  type = string
}

variable "enable_cloudwatch" {
  type    = bool
  default = true
}

variable "tags" {
  type    = map(string)
  default = {}
}