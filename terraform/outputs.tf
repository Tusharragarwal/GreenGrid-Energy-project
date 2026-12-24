output "vpc_id" {
  description = "GreenGrid VPC ID"
  value       = aws_vpc.greengrid_vpc.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.greengrid_public_subnet.id
}

output "security_group_id" {
  description = "Application security group ID"
  value       = aws_security_group.greengrid_sg.id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.greengrid_server.id
}

output "ec2_public_ip" {
  description = "EC2 public IP"
  value       = aws_instance.greengrid_server.public_ip
}

output "ec2_public_dns" {
  description = "EC2 public DNS"
  value       = aws_instance.greengrid_server.public_dns
}

output "application_url" {
  description = "GreenGrid application URL after deployment"
  value       = "http://${aws_instance.greengrid_server.public_ip}:5000"
}

output "storage_bucket_name" {
  description = "S3 bucket name, if created"

  value = (
    var.create_storage_bucket
    ? aws_s3_bucket.greengrid_storage[0].bucket
    : null
  )
}

output "ec2_key_pair_name" {
  description = "GreenGrid EC2 SSH Key Pair"
  value       = aws_key_pair.greengrid_key.key_name
}