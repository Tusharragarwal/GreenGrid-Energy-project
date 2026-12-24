variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "greengrid-energy"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "team_name" {
  description = "Team name"
  type        = string
  default     = "greengrid-team"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing approved EC2 key pair name"
  type        = string
  default     = null
}

variable "allowed_ssh_cidr" {
  description = "Approved public IP CIDR for SSH access"
  type        = string
  default     = null
}

variable "allowed_app_cidr" {
  description = "Approved CIDR for application access"
  type        = string
}

variable "create_storage_bucket" {
  description = "Create S3 artifact and backup bucket"
  type        = bool
  default     = false
}

variable "storage_bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = null
}