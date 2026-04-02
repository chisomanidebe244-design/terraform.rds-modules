provider "aws" {
  region = "us-east-1"
}
module "vpc" {
  source                   = "./modules/vpc"
  name                     = var.name
  vpc_cidr                 = var.vpc_cidr
  subnet_cidrs             = var.subnet_cidrs
  rds_private_subnet_cidrs = var.rds_private_subnet_cidrs
  availability_zones       = var.availability_zones
}
module "ec2" {
  source             = "./modules/ec2"
  name               = var.name
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.vpc.public_subnet_ids[1]
  security_group_ids = [module.rds.ec2_security_group_id]
  key_name           = var.key_name
}
module "rds" {
    source             = "./modules/rds"
  name               = var.name
  vpc_id             = module.vpc.aws_vpc_id
  private_subnet_ids = module.vpc.rds_private_subnet_ids
  allowed_cidr       = var.allowed_cidr
  engine             = var.engine
  engine_version     = var.engine_version
  instance_class     = var.instance_class
  allocated_storage  = var.allocated_storage
  db_name            = var.db_name
  username           = var.username
  password           = var.password
}
