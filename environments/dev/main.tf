provider "aws" {
  region = var.aws_region
}

resource "aws_key_pair" "this" {
  key_name   = "${var.project}-${var.environment}-key"
  public_key = file("~/.ssh/my_terraform_key.pub")
}

module "iam" {
  source      = "../../modules/iam"

  project     = var.project
  environment = var.environment
  role_name   = "ec2-role"
}

module "vpc" {
  source = "../../modules/vpc"

  project = var.project
  environment = var.environment
  vpc_cidr = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

module "s3" {
  source      = "../../modules/s3"
  bucket_name = var.bucket_name
  environment = var.environment
}

module "security_group" {
  source = "../../modules/security_group"

  project     = var.project
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
}

module "efs" {
  source = "../../modules/efs"

  project            = var.project
  environment        = var.environment
  private_subnet_ids = module.vpc.private_subnet_ids
  efs_sg_id          = module.security_group.efs_sg_id
}

module "alb" {
  source            = "../../modules/alb"

  project           = var.project
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.security_group.alb_sg_id
}

module "autoscaling" {
  source = "../../modules/autoscaling"

  project               = var.project
  environment           = var.environment
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  key_name = aws_key_pair.this.key_name
  s3_bucket_name = module.s3.bucket_name
  ec2_sg_id             = module.security_group.ec2_sg_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  target_group_arn      = module.alb.target_group_arn
  efs_dns_name          = module.efs.efs_dns_name
  instance_profile_name = module.iam.instance_profile_name
  min_size              = var.min_size
  max_size              = var.max_size
  desired_capacity      = var.desired_capacity
}


module "rds" {
  source = "../../modules/rds"

  project            = var.project
  environment        = var.environment
  private_subnet_ids = module.vpc.private_subnet_ids
  rds_sg_id          = module.security_group.rds_sg_id
  db_name            = var.db_name
  db_user            = var.db_user
  db_password        = var.db_password
}


