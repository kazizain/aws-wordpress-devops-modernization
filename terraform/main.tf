terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

variable "ami_id" {
  type = string
}

resource "aws_instance" "wordpress" {
  ami           = var.ami_id
  instance_type = "t3.micro"

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name    = "wordpress-devops-server"
    Project = "WordPress-Modernization"
  }
}
