terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "lab" {
  bucket = "sigmoid-iac-adityaraj-16apr26"

  tags = {
    Name    = "sigmoid-iac-adityaraj-16apr26"
    Owner   = "adityaraj"
    Lab     = "IaC-S3-CICD"
    Cleanup = "aws-cli-destroy"
  }
}

resource "aws_s3_object" "hello" {
  bucket  = aws_s3_bucket.lab.id
  key     = "1.txt"
  content = "Hello from Terraform pipeline - adityaraj"
}

output "bucket_name" {
  value = aws_s3_bucket.lab.id
}
