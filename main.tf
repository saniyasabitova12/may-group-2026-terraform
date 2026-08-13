resource "aws_iam_user" "lb" {
  name = "Kaizen"
}

resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("~/.ssh/my-laptop-key.pub")
}

resource "aws_s3_bucket" "example" {
  bucket = "kaizen-saniyas"
}

resource "aws_s3_object" "object" {
  depends_on = [aws_s3_bucket.example]
  bucket     = "kaizen-saniyas"
  key        = "provider.tf"
  source     = "provider.tf"
}