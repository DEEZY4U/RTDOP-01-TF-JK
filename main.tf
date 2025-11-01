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

module "ec2-jenkins" {
  source                    = "./ec2-jenkins"
  ami_id                    = var.ec2_ami_id
  instance_type             = "t2.medium"
  tag_name                  = "Jenkins:Ubuntu"
  public_key                = var.public_key
  subnet_id                 = tolist(module.networking.dev_rtdop_01_public_subnets)[0]
  sg_for_jenkins            = [module.security-groups.sg_ec2_sg_ssh_http_id, module.security-groups.sg_ec2_jenkins_sg_id]
  enable_public_ip_address  = true
  user_data_install_jenkins = templatefile("./jenkins-runner/jenkins-installer.sh", {})
}

module "lb-target-group" {
  source = "./lb-target-group"
  lb_target_group_name = "jenkins-lb-target-group"
  lb_target_group_port = 8080
  lb_target_group_protocol = "HTTP"
  vpc_id = module.networking.dev_rtdop_01_vpc_id
  ec2_instance_id = module.ec2-jenkins.ec2_jenkins_instance_id
}

module "alb" {
  source = "./load-balancer"
  lb_name = "dev-rtdop-01-alb"
  is_external = false
  lb_type = "application"
  sg_enable_ssh_https = module.security-groups.sg_ec2_sg_ssh_http_id
  subnet_ids = tolist(module.networking.dev_rtdop_01_public_subnets)
  lb_target_group_arn = module.lb-target-group.dev_rtdop_01_lb_target_group_arn
  ec2_instance_id = module.ec2-jenkins.ec2_jenkins_instance_id
  tag_name = "dev-rtdop-01-alb"
  lb_listner_port = 80
  lb_listner_protocol = "HTTP"
  lb_listner_default_action = "forward"
  lb_https_listner_port = 443
  lb_https_listner_protocol = "HTTPS"
  dev_rtdop_01_acm_arn = module.aws_certification_manager.dev_rtdop_01_acm_arn
  lb_target_group_attachment_port = 8080
}

module "hosted-zone" {
  source = "./hosted-zone"
  domain_name = "test.deezyboi.space"
  aws_lb_dns_name = module.alb.aws_lb_dns_name
  aws_lb_zone_id = module.alb.aws_lb_zone_id
}

module "aws_certification_manager" {
  source = "./certficate-manager"
  domain_name = "test.deezyboi.space"
  hosted_zone_id = module.hosted-zone.hosted_zone_id
}