# 1. Local Architecture Validation Setup
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Emulate AWS locally without needing real cloud login keys
provider "aws" {
  region                      = "us-east-1"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  access_key                  = "mock_key"
  secret_key                  = "mock_secret"
}

# 2. Build the Isolated Virtual Private Cloud Network (VPC)
resource "aws_vpc" "food_platform_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "food-platform-vpc"
  }
}

# 3. Create the Security Firewall (Security Group)
resource "aws_security_group" "platform_firewall" {
  name        = "food-platform-firewall"
  description = "Allow inbound traffic for Flask API and MySQL database"
  vpc_id      = aws_vpc.food_platform_vpc.id

  # Allow Flask Backend App Web Traffic
  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow Isolated MySQL Database Traffic
  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"] 
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 4. Provision the Cloud Compute Server Instance (EC2)
resource "aws_instance" "backend_server" {
  ami           = "ami-0c55b159cbfafe1f0" 
  instance_type = "t2.micro"             
  vpc_security_group_ids = [aws_security_group.platform_firewall.id]

  tags = {
    Name = "FoodOrdering-Backend-Server"
  }
}