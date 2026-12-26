terraform {
  backend "s3" {
    bucket = "terra-state1c"
    key    = "terraform.tfsate"
    region = "us-east-1"
  }
}