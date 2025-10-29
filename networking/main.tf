variable "vpc_cidr" {}
variable "vpc_name" {}
variable "cidr_public_subnet" {}
variable "cidr_private_subnet" {}
variable "eu_availability_zone" {}

output "dev_rtdop_01_vpc_id" {
  value = aws_vpc.dev_rtdop_01_vpc_us_west_2.id
}

output "dev_rtdop_01_public_subnets" {
  value = aws_subnet.dev_rtdop_01_public_subnets.*.id
}

output "dev_rtdop_01_private_subnets" {
  value = aws_subnet.dev_rtdop_01_private_subnets.*.id
}

resource "aws_vpc" "dev_rtdop_01_vpc_us_west_2" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}

# Set Public Subnet
resource "aws_subnet" "dev_rtdop_01_public_subnets" {
  count             = length(var.cidr_public_subnet)
  vpc_id            = aws_vpc.dev_rtdop_01_vpc_us_west_2.id
  cidr_block        = element(var.cidr_public_subnet, count.index)
  availability_zone = element(var.eu_availability_zone, count.index)

  tags = {
    Name = "dev-rtdop-01-public-subnet-${count.index + 1}"
  }
}

# Set Private Subnet
resource "aws_subnet" "dev_rtdop_01_private_subnets" {
  count             = length(var.cidr_private_subnet)
  vpc_id            = aws_vpc.dev_rtdop_01_vpc_us_west_2.id
  cidr_block        = element(var.cidr_private_subnet, count.index)
  availability_zone = element(var.eu_availability_zone, count.index)

  tags = {
    Name = "dev-rtdop-01-private-subnet-${count.index + 1}"
  }
}

# Set Internet Gateway
resource "aws_internet_gateway" "dev_rtdop_01_internet_gateway" {
  vpc_id = aws_vpc.dev_rtdop_01_vpc_us_west_2.id

  tags = {
    Name = "dev-rtdop-01-igw"
  }
}

# Set Public Route Table
resource "aws_route_table" "dev_rtdop_01_public_route_table" {
  vpc_id = aws_vpc.dev_rtdop_01_vpc_us_west_2.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev_rtdop_01_internet_gateway.id
  }

  tags = {
    Name = "dev-rtdop-01-public-rt"
  }
}

# Set Route Table Association: Public Subnets
resource "aws_route_table_association" "dev_rtdop_01_public_rt_subnet_association" {
  route_table_id = aws_route_table.dev_rtdop_01_public_route_table.id
  count          = length(aws_subnet.dev_rtdop_01_public_subnets)
  subnet_id      = aws_subnet.dev_rtdop_01_public_subnets[count.index].id
}

# Set Private Route Table
resource "aws_route_table" "dev_rtdop_01_private_route_table" {
  vpc_id = aws_vpc.dev_rtdop_01_vpc_us_west_2.id

  tags = {
    Name = "dev-rtdop-01-private-rt"
  }
}

# Set Route Table Association: Private Subnets
resource "aws_route_table_association" "dev_rtdop_01_private_rt_subnet_association" {
  route_table_id = aws_route_table.dev_rtdop_01_private_route_table.id
  count          = length(aws_subnet.dev_rtdop_01_private_subnets)
  subnet_id      = aws_subnet.dev_rtdop_01_private_subnets[count.index].id
}