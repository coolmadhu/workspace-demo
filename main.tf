terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "terraform-state-12345-dev"
    key    = "terraform-workspaces-demo/terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  env = terraform.workspace
}

resource "aws_s3_bucket" "bucket" {
  bucket = "my-app-${local.env}-bucket-001"

  tags = {
    Environment = local.env
    ManagedBy   = "Terraform"
    Prashant    = "TerraformDemo"
  }
}