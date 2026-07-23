required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.55.0"
    }
  }

provider "aws" "my" {
  config {
    region = "ap-south-1"
  }
  
}
component "ecs"{
    source = "../ecs"

    providers = {
      aws = provider.aws.my
    }
}

component "vpc" {
    source ="../vpc"

    providers = {
      aws = provider.aws.my
    }
}