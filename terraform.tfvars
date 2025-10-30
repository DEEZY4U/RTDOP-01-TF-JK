vpc_cidr             = "11.0.0.0/16"
vpc_name             = "dev-rtdop-01-us-west-vpc-1"
cidr_public_subnet   = ["11.0.1.0/24", "11.0.3.0/24"]
cidr_private_subnet  = ["11.0.2.0/24", "11.0.4.0/24"]
eu_availability_zone = ["us-west-2a", "us-west-2b"]

ec2_ami_id = "ami-03aa99ddf5498ceb9"

public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDpzaARp8XoGY3O1cvgGqXA5kTYNokhF4RI0E28iNRqF deezy@elaine"