terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "demo" {
  bucket = "katgal-${terraform.workspace}-bucket-588"

  tags = {
    Environment = terraform.workspace
  }
}
