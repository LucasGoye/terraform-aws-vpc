variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type = string
}

variable "name" {
  description = "The name of the VPC"
  type = string
}

variable "environment" {
  description = "The environment for the VPC"
  type = string
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev, staging or prod"
  }
}

variable "public_subnets" {
  description = "The public subnets for the VPC"
  type = map(object({
    cidr = string
    az   = string
  }))
}

variable "private_subnets" {
  description = "The private subnets for the VPC"
  type = map(object({
    cidr = string
    az   = string
  }))
}

