
module "app_vpc" {
  source = "./modules/vpc"

  vpc_cidr            = var.vpc_cidr
  azs                 = var.azs
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

module "app_security_group" {
  source = "./modules/security-group"

  vpc_id = module.app_vpc.vpc_id
}

module "alb" {
  source = "./modules/alb"

  vpc_id           = module.app_vpc.vpc_id
  public_subnet_id = module.app_vpc.public_subnet_ids
  alb_sg_id        = module.app_security_group.alb_sg_id
}

module "iam" {
  source      = "./modules/iam"
  name_prefix = "app"
}

module "ec2" {
  source               = "./modules/ec2"
  ami_id               = "ami-03446a3af42c5e74e"
  instance_type        = "t3.micro"
  subnet_ids           = module.app_vpc.private_subnet_ids
  security_group_ids   = [module.app_security_group.ec2_sg_id]
  iam_instance_profile = module.iam.instance_profile_name
  azs                  = module.app_vpc.azs
  name_prefix          = "app"
  efs_id          = module.efs.efs_id
  access_point_id = module.efs.access_point_id
  

  target_group_arn = module.alb.target_group_arn

  tags = {
    Environment = terraform.workspace
    Project     = "3tier-app"
  }
}

module "s3" {
  source = "./modules/s3"

  s3_bucket_name = "anurag-app-bucket"
  iam_role_name  = module.iam.ec2_role_name
}

module "efs" {
  source = "./modules/efs"

  private_subnets   = module.app_vpc.private_subnet_ids
  azs              = module.app_vpc.azs
  ec2_security_group = module.app_security_group.ec2_sg_id
}

module "secrets_manager" {
  source = "./modules/secrets-manager"

  name_prefix    = "app"
  db_username    = var.db_username
  db_password    = var.db_password
  iam_role_name  = module.iam.ec2_role_name
}
module "rds" {

  source = "./modules/rds"

  name_prefix = var.name_prefix

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  instance_class = var.instance_class

  subnet_ids = slice(module.app_vpc.private_subnet_ids, 0, 2)

  vpc_security_group_ids = [
    module.app_security_group.rds_sg_id
  ]

  multi_az = var.multi_az
}