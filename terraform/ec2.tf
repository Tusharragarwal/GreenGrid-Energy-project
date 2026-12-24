# ==========================================
# AMAZON LINUX 2023 AMI
# ==========================================

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# ==========================================
# EC2 INSTANCE
# ==========================================

resource "aws_instance" "greengrid_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.greengrid_public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.greengrid_sg.id
  ]

  associate_public_ip_address = true

  key_name = aws_key_pair.greengrid_key.key_name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "${var.project_name}-server"
  }
}