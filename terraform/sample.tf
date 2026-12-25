provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "myec2" {
  ami                    = "ami-0b9649a2b81396507"
  instance_type          = "t3.micro"
  key_name               = "ram-key"
  vpc_security_group_ids = "sg-069e3eb70c006d5b3"
  tags = {
    Name       = "myec2instance"
    name       = "sujit"
    department = "IT"
    project    = "mars"
  }
}
