resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.name}-vpc"
  }
}
resource "aws_subnet" "ec2public_subnet" {
  count                   = length(var.subnet_cidrs)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.name}-subnet-${count.index + 1}"
  }
}
resource "aws_subnet" "rdsprivate_subnet" {
  count                   = length(var.rds_private_subnet_cidrs)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.rds_private_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false
  tags = {
    Name = "${var.name}-rds-private-subnet-${count.index + 1}"
  }
}
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "${var.name}-igw"
  }
}
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.my_vpc.id
   route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }
  tags = {
    Name = "${var.name}-public-rt"
  }
}
#associate public route table with public subnets
resource "aws_route_table_association" "public_rt_assoc" {
  count          = length(var.subnet_cidrs)
  subnet_id      = aws_subnet.ec2public_subnet[count.index].id
  route_table_id = aws_route_table.public_rt.id
}