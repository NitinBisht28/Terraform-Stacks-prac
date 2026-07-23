terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.55.0"
    }
  }
  backend "s3" {
    bucket = "nitin-terraform-state12345"
    key = "ecs/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile =true
    
  }
}

provider "aws" {
  region = var.aws_region
}