module "vpc" {
  source      = "./modules/vpc"
  region      = var.region
  common_tags = local.common_tags
}

module "security_groups" {
  source      = "./modules/security_groups"
  vpc_id      = module.vpc.vpc_id
  common_tags = local.common_tags
  ip_ec2_bastion = module.instance_ec2.ip_ec2_bastion
}

module "iam" {
  source      = "./modules/iam"
  common_tags = local.common_tags
}

module "s3" {
  source      = "./modules/s3"
  common_tags = local.common_tags
}

module "instance_ec2" {
  source               = "./modules/instance_ec2"
  region               = var.region
  public_subnets_ids   = module.vpc.public_subnets_ids
  private_subnets_ids  = module.vpc.private_subnets_ids
  iam_instance_profile = module.iam.ec2_instance_profile_name
  bastion_sg_id        = module.security_groups.bastion_sg_id
  private_ec2_sg_id    = module.security_groups.private_ec2_sg_id
  common_tags          = local.common_tags
}