variable "ami_id" {}
variable "instance_type" {}
variable "tag_name" {}
variable "public_key" {}
variable "subnet_id" {}
variable "sg_for_jenkins" {}
variable "enable_public_ip_address" {}
variable "user_data_install_jenkins" {}

output "ec2_jenkins_instance_id" {
  value = aws_instance.ec2_jenkins_instance.id
}

output "ssh_connection_string_for_ec2" {
  value = format("%s%s", "ssh -i /home/deezy/.ssh/AWS_EC2_TF_JK ubuntu@", aws_instance.ec2_jenkins_instance.public_ip)
}

output "dev_rtdop_01_ec2_instance_public_ip" {
  value = aws_instance.ec2_jenkins_instance.public_ip
}

resource "aws_instance" "ec2_jenkins_instance" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.sg_for_jenkins
  associate_public_ip_address = var.enable_public_ip_address
  key_name                    = "AWS_EC2_TF_JK"
  user_data                   = var.user_data_install_jenkins

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name = var.tag_name
  }
}

resource "aws_key_pair" "ec2_jenkins_instance_public_key" {
  key_name   = "AWS_EC2_TF_JK"
  public_key = var.public_key
}