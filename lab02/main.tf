terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

#################################################
# Get Latest Amazon Linux 2023 AMI
#################################################

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name = "name"
    values = ["al2023-ami-2023*"]
  }

}

#################################################
# Default VPC
#################################################

data "aws_vpc" "default" {
  default = true
}

#################################################
# Default Subnet
#################################################

data "aws_subnets" "default" {

  filter {
    name = "vpc-id"

    values = [data.aws_vpc.default.id]
  }

}

#################################################
# Security Group
#################################################

resource "aws_security_group" "web_sg" {

  name = "terraform-web-sg"

  description = "Allow SSH and HTTP"

  vpc_id = data.aws_vpc.default.id

  ingress {

    description = "SSH"

    from_port = 22

    to_port = 22

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {

    description = "HTTP"

    from_port = 80

    to_port = 80

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

}
#################################################
# EC2 Instance
#################################################

resource "aws_instance" "web" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  subnet_id = data.aws_subnets.default.ids[0]

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash

dnf update -y

dnf install httpd -y

systemctl enable httpd

systemctl start httpd

echo "<h1>Terraform Lab by Kiran</h1>" > /var/www/html/index.html

EOF

  tags = {

    Name = "Terraform-Web"

  }

}
