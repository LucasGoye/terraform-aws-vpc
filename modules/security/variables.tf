variable "vpc_id" {
  type        = string
  description = "VPC ID where security groups will be created"
}

variable "my_ip" {
  type        = string
  description = "Your public IP in CIDR format (x.x.x.x/32)"
}
