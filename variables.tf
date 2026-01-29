variable "aws_region" {
  description = "The AWS region to deploy insfrastructure"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "The environment for the insfrastructure"
  type        = string
  default     = "dev"
}

variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "name" {
  description = "The name of the VPC"
  type        = string
}

variable "public_subnets" {
  description = "The public subnets for the VPC"
  type = map(object({
    cidr = string
    az   = string
  }))

  validation {
    condition     = length(var.public_subnets) > 0
    error_message = "At least one public subnet must be defined"
  }
}

variable "private_subnets" {
  description = "The private subnets for the VPC"
  type = map(object({
    cidr = string
    az   = string
  }))
}