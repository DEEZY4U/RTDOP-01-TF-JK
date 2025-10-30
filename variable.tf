variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR value"
}

variable "vpc_name" {
  type        = string
  description = "RTDOP 01 VPC 1"
}

variable "cidr_public_subnet" {
  type        = list(string)
  description = "Public Subnet CIDR values"
}

variable "cidr_private_subnet" {
  type        = list(string)
  description = "Private Subnet CIDR values"
}

variable "eu_availability_zone" {
  type        = list(string)
  description = "Availability Zones"
}

variable "public_key" {
  type = string
  description = "RTDOP 01 Public Key for EC2 Instance"
}

variable "ec2_ami_id" {
  type = string
  description = "RTDOP EC2 AMI Id"
}