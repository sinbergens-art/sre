variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Used as a prefix for all resource names and tags"
  type        = string
  default     = "sre-shop"
}

variable "environment" {
  description = "Deployment environment (dev / staging / prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = <<EOT
EC2 instance type. Defaults to t3.medium (2 vCPU / 4 GB RAM) — needed
because we run 9 containers (5 microservices + frontend + Postgres +
Prometheus + Grafana). For a tighter budget use t3.small (2 GB RAM)
but expect occasional OOM. t2.micro (free tier) is NOT enough.
EOT
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Name of an existing AWS EC2 key pair for SSH access"
  type        = string
  # No default - user must provide their own key in terraform.tfvars
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH (port 22). For safety, set to your_ip/32."
  type        = string
  default     = "0.0.0.0/0"
}

variable "vpc_cidr" {
  description = "CIDR for the VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR for the public subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "availability_zone" {
  description = "AZ to launch the instance in. If empty, the first AZ of the region is used."
  type        = string
  default     = ""
}

variable "ami_id" {
  description = "Ubuntu 22.04 LTS AMI ID (eu-central-1 by default)."
  type        = string
  default     = "ami-0faab6bdbac9486fb"
}
