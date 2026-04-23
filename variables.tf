variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short name used in resource naming and tagging."
  type        = string
  default     = "platform-starter"
}

variable "environment" {
  description = "Deployment stage (for example dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDRs for public subnets (one per AZ, smallest /24 recommended)."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition     = length(var.public_subnet_cidrs) >= 1
    error_message = "Provide at least one public subnet CIDR."
  }
}

variable "instance_type" {
  description = "EC2 instance type for the demo web host."
  type        = string
  default     = "t3.micro"
}

variable "ssh_ingress_cidr" {
  description = "CIDR allowed to reach SSH (port 22). Restrict to your IP in real use."
  type        = string
}

variable "enable_http_from_internet" {
  description = "If true, allow HTTP (80) from 0.0.0.0/0 for a simple public demo."
  type        = bool
  default     = true
}
variable "root_volume_size" {
  description = "Root volume size for EC2"
  type        = number
  default     = 30
}