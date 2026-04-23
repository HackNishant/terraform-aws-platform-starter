data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, min(2, length(data.aws_availability_zones.available.names)))
  # Keep subnet count aligned with AZs used (starter assumes at most two public subnets).
  public_subnet_cidrs = slice(
    var.public_subnet_cidrs,
    0,
    min(length(var.public_subnet_cidrs), length(local.azs))
  )
}

module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr
}

module "subnets" {
  source = "./modules/subnets"

  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.vpc.internet_gateway_id
  public_subnet_cidrs = local.public_subnet_cidrs
  availability_zones  = local.azs
}

module "security_groups" {
  source = "./modules/security_groups"

  project_name               = var.project_name
  environment                = var.environment
  vpc_id                     = module.vpc.vpc_id
  ssh_ingress_cidr           = var.ssh_ingress_cidr
  enable_http_from_internet  = var.enable_http_from_internet
}

module "ec2" {
  source = "./modules/ec2"

  project_name   = var.project_name
  environment    = var.environment
  instance_type  = var.instance_type
  root_volume_size = var.root_volume_size 
  subnet_id      = module.subnets.public_subnet_ids[0]
  security_group_ids = [
    module.security_groups.instance_security_group_id,
  ]
}
