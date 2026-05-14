#!/usr/bin/env bash
# Terraform snippet for a quick AWS pivot lab
# Creates a VPC with public + private subnets

resource "aws_vpc" "lab" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "ssh-lab-vpc" }
}

resource "aws_subnet" "dmz" {
  vpc_id            = aws_vpc.lab.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true
  tags = { Name = "lab-dmz" }
}

resource "aws_subnet" "internal" {
  vpc_id            = aws_vpc.lab.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"
  # No public IP — only reachable through DMZ hosts
  tags = { Name = "lab-internal" }
}

# Security group for DMZ: allow SSH from your IP only
resource "aws_security_group" "dmz_sg" {
  vpc_id = aws_vpc.lab.id
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["YOUR.IP.HERE/32"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Security group for internal: only allow from DMZ subnet
resource "aws_security_group" "internal_sg" {
  vpc_id = aws_vpc.lab.id
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["10.0.1.0/24"]
  }
}
