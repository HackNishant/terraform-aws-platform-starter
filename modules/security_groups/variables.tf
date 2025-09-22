variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "ssh_ingress_cidr" {
  type = string
}

variable "enable_http_from_internet" {
  type = bool
}
