variable "name" {
  description = "Base name for resources"
  type        = string
}

variable "environment" {
  description = "Environment (dev, staging, prod)"
  type        = string
}

variable "tenant" {
  description = "Tenant or project identifier"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}
