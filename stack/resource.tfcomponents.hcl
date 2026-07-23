terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.55.0"
    }
  }
}

component "ecs"{
    source = "../ecs"
}

component "vpc" {
    source ="../vpc"
}