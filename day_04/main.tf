provider "aws" {
  region  = "ap-southeast-2"
  profile = "terraform"
}

# VPC Module
module "vpc" {
  source = "./module/VPC"
}

# EC2 Module
module "ec2" {
  source    = "./module/EC2"
  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_id
}