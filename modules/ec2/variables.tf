variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}
variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 30
}