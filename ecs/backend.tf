terraform {

  backend "s3" {
    bucket = "nitin-terraform-state12345"
    key = "ecs/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile =true
    
  }
}
