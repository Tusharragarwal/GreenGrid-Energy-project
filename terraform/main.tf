# ==========================================
# VPC
# ==========================================

resource "aws_vpc" "greengrid_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}


# ==========================================
# INTERNET GATEWAY
# ==========================================

resource "aws_internet_gateway" "greengrid_igw" {
  vpc_id = aws_vpc.greengrid_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}


# ==========================================
# PUBLIC SUBNET
# ==========================================

resource "aws_subnet" "greengrid_public_subnet" {
  vpc_id                  = aws_vpc.greengrid_vpc.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}


# ==========================================
# ROUTE TABLE
# ==========================================

resource "aws_route_table" "greengrid_route_table" {
  vpc_id = aws_vpc.greengrid_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.greengrid_igw.id
  }

  tags = {
    Name = "${var.project_name}-route-table"
  }
}


# ==========================================
# ROUTE TABLE ASSOCIATION
# ==========================================

resource "aws_route_table_association" "greengrid_association" {
  subnet_id      = aws_subnet.greengrid_public_subnet.id
  route_table_id = aws_route_table.greengrid_route_table.id
}