resource "aws_security_group" "greengrid_sg" {
  name_prefix = "${var.project_name}-sg-"
  description = "Security group for GreenGrid application"
  vpc_id      = aws_vpc.greengrid_vpc.id

  tags = {
    Name = "${var.project_name}-security-group"
  }
}


# SSH ACCESS - ONLY APPROVED IP

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  count = var.allowed_ssh_cidr == null ? 0 : 1

  security_group_id = aws_security_group.greengrid_sg.id

  cidr_ipv4   = var.allowed_ssh_cidr
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  description = "SSH from approved IP"
}


# APPLICATION ACCESS

resource "aws_vpc_security_group_ingress_rule" "application" {
  security_group_id = aws_security_group.greengrid_sg.id

  cidr_ipv4   = var.allowed_app_cidr
  from_port   = 5000
  to_port     = 5000
  ip_protocol = "tcp"

  description = "GreenGrid application access"
}


# OUTBOUND ACCESS

resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.greengrid_sg.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  description = "Outbound connectivity for package installation"
}