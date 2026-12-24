module "vpc" {
  source      = "../../modules/vpc"
  name_prefix = local.name_prefix
}

module "iam" {
  source      = "../../modules/iam"
  name_prefix = local.name_prefix
}

module "ec2" {
  source                = "../../modules/ec2"
  name_prefix           = local.name_prefix
  subnet_id             = module.vpc.public_subnet_id
  vpc_id                = module.vpc.vpc_id
  instance_profile_name = module.iam.instance_profile_name
  http_tokens           = var.http_tokens
  allowed_cidr          = var.allowed_cidr
}