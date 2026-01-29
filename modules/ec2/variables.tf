variable "name" {
  type        = string
  description = "Name tag for the instance"
}

variable "subnet_id" {
  type        = string
}

variable "security_group_ids" {
  type        = list(string)
}

variable "instance_type" {
  type        = string
}

variable "key_name" {
  type        = string
  default     = null
}

variable "associate_public_ip" {
  type        = bool
  default     = false
}

variable "user_data" {
  type    = string
  default = null
}

variable "iam_instance_profile" {
  type    = string
  default = null
}
