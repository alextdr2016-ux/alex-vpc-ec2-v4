variable "region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "eu-north-1"
}

variable "vpc_name" {
  description = "The name of vpc resource."
  type        = string
  default     = "alex_vpc_v4"
}

variable "vpc_cidr" {
  description = "10.0.0.0/16."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_name" {
  description = "Name of the subnet."
  type        = string
  default     = "alex_subnet_v4"
}

variable "subnet_cidr" {
  description = "10.0.1.0/24."
  type        = string
  default     = "10.0.1.0/24"
}


variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.nano"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance."
  type        = string
  default     = "ami-0c7d68785ec07306c" # Amazon Linux 2 AMI in eu-north-1
}

variable "security_group_name" {
  description = "Name of the security group."
  type        = string
  default     = "alex_sg_v4"
}

variable "instance_name" {
  description = "The name of the instance."
  type        = string
  default     = "alex_instance_v4"
}

variable "availability_zone" {
  description = "The availability zone to deploy resources in."
  type        = string
  default     = "eu-north-1a"
}
