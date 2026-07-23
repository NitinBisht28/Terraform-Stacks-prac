terraform {
  backend "s3" {

    bucket       = "nitin-terraform-state12345"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
