provider "aws" {
  region = var.region
}

data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "./modules/vpc"

  cluster_name           = var.cluster_name
  vpc_cidr               = var.vpc_cidr
  availability_zones     = var.availability_zones
  private_subnet_cidrs   = var.private_subnet_cidrs
  public_subnet_cidrs    = var.public_subnet_cidrs
  tags                   = var.tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name          = var.cluster_name
  cluster_version       = var.cluster_version
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  public_subnet_ids     = module.vpc.public_subnet_ids
  tags                  = var.tags

  # Node group configuration
  node_group_name       = var.node_group_name
  instance_types        = var.instance_types
  desired_size          = var.desired_size
  max_size              = var.max_size
  min_size              = var.min_size
  volume_size           = var.volume_size
  volume_type           = var.volume_type
  volume_encrypted      = var.volume_encrypted
  node_labels           = var.node_labels
  node_tags             = var.tags
  ssh_allow             = var.ssh_allow
  max_unavailable       = var.max_unavailable

  # IAM addon policies (enabled by default)
  enable_autoscaler_policy = true
  enable_cloudwatch_policy = true
  enable_xray_policy       = true
}