module "networking" {
  source               = "./networking"
  vpc_cidr             = var.vpc_cidr
  vpc_name             = var.vpc_name
  cidr_public_subnet   = var.cidr_public_subnet
  cidr_private_subnet  = var.cidr_private_subnet
  eu_availability_zone = var.eu_availability_zone
}

module "security-groups" {
  source              = "./security-groups"
  ec2_sg_name         = "SG for SSH, HTTP & HTTPS"
  ec2_jenkins_sg_name = "SG for Jenkins Port"
  vpc_id              = module.networking.dev_rtdop_01_vpc_id
}