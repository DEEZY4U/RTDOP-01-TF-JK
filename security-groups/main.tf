variable "ec2_sg_name" {}
variable "ec2_jenkins_sg_name" {}
variable "vpc_id" {}

output "sg_ec2_sg_ssh_http_id" {
  value = aws_security_group.ec2_sg_ssh_http.id
}

output "sg_ec2_jenkins_sg_id" {
  value = aws_security_group.ec2_jenkins_sg_port.id
}

resource "aws_security_group" "ec2_sg_ssh_http" {
  name        = var.ec2_sg_name
  description = "Enable the Port 22(SSH), Port 80(HTTP) & Port 443(HTTPS)"
  vpc_id      = var.vpc_id

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    description = "Allow remote SSH from anywhere"
  }
  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    description = "Allow remote HTTP requests from anywhere"
  }
  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    description = "Allow remote HTTPS request from anywhere"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    description = "Allow all outgoing request"
  }

  tags = {
    Name = "SG to allow SSH, HTTP & HTTPS"
  }
}

resource "aws_security_group" "ec2_jenkins_sg_port" {
  name        = var.ec2_jenkins_sg_name
  vpc_id      = var.vpc_id
  description = "Enable the Jenkins Port 8080"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    description = "Allow Jenkins Port 8080"
  }

  tags = {
    Name = "SG to allow JENKINS"
  }
}