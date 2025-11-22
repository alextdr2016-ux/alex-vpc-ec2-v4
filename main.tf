terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}


resource "aws_vpc" "alex_vpc_v4" {
  cidr_block         = var.vpc_cidr
  instance_tenancy   = "default"
  enable_dns_support = true

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "alex_public_subnet_v4" {
  vpc_id                  = aws_vpc.alex_vpc_v4.id
  cidr_block              = var.subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true
  tags = {
    Name = var.subnet_name
  }
}

resource "aws_internet_gateway" "alex_igw_v4" {
  vpc_id = aws_vpc.alex_vpc_v4.id

  tags = {
    Name = "alex_igw_v4"
  }
}

resource "aws_route_table" "alex_route_table_public_v4" {
  vpc_id = aws_vpc.alex_vpc_v4.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.alex_igw_v4.id
  }
  tags = {
    Name = "alex_route_table_public_v4"
  }
  
}

resource "aws_route_table_association" "alex_rta_v4" {
  subnet_id      = aws_subnet.alex_public_subnet_v4.id
  route_table_id = aws_route_table.alex_route_table_public_v4.id
}

resource "aws_security_group" "alex_sg_v4" {
  name        = var.security_group_name
  description = "Security group for alex_instance_v4"
  vpc_id      = aws_vpc.alex_vpc_v4.id


  # Rule to allow SSH access
  ingress {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      }
    # Rule to allow HTTP access
  ingress {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow HTTP access"
      }

    # Rule to HTTPS access

  ingress {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow HTTPS access"
    }

  egress {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow all outbound traffic"
    }
    tags = {
      Name = "alex_sg_v4"
    }
}

  


resource "aws_instance" "alex_public_instance_v4" {
  ami                         = var.ami_id # Amazon Linux 2 AMI in eu-north-1
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.alex_public_subnet_v4.id
  vpc_security_group_ids      = [aws_security_group.alex_sg_v4.id]
  associated_public_ip_address = true

  tags = {
    Name = "alex_public_instance_v4"
  }
}


