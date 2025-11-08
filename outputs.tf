output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of public subnets."
  value       = module.subnets.public_subnet_ids
}

output "instance_id" {
  description = "EC2 instance ID."
  value       = module.ec2.instance_id
}

output "instance_public_ip" {
  description = "Public IPv4 address of the instance (if assigned)."
  value       = module.ec2.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the instance."
  value       = module.ec2.public_dns
}
