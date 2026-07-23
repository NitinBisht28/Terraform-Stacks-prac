resource "aws_s3_bucket" "my-bucket" {
  bucket = "nitin-terraform-state12345"

  tags = {
    Name = "s3-backend"
  }
}

resource "aws_s3_bucket_versioning" "tfstate" {
  bucket = aws_s3_bucket.my-bucket.id

  versioning_configuration {
    status = "Enabled"
  }
  
}