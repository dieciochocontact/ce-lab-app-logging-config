variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
}

variable "ami" {
  description = "Ubuntu 22.04 AMI"
  default     = "ami-0c7217cdde317cfec"
}

variable "app_name" {
  description = "Application name"
  default     = "app-logging-server"
}

variable "subnet_id" {
  description = "Subnet ID"
  default     = "subnet-031616e268fb00cae"
}

variable "vpc_id" {
  description = "VPC ID"
  default     = "vpc-0752e5b52423377b0"
}
