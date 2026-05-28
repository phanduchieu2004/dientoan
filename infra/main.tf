terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_security_group" "demo_sg" {
  name        = "demo-sg"
  description = "Allow HTTP and SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "staging" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  tags = {
    Name = "demo-staging"
  }
  user_data = templatefile("${path.module}/user_data.sh.tpl", {
    image        = var.image
    image_tag    = var.image_tag
    ghcr_username = var.ghcr_username
    ghcr_token   = var.ghcr_token
  })
}

resource "aws_instance" "production" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  tags = {
    Name = "demo-production"
  }
  user_data = templatefile("${path.module}/user_data.sh.tpl", {
    image        = var.image
    image_tag    = var.image_tag
    ghcr_username = var.ghcr_username
    ghcr_token   = var.ghcr_token
  })
}
