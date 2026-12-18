provider "aws" {
    region - "us-east-1"
}
resource "aws_instance" "myec2"{
    ami - "ami-0b9649a2b81396507"
    instance_type ="t3.micro"
    key_name = "sujit-key"
    vpc_security_group_ids = "sg-012e16c9a2d1c2edf"
    tags = {
        Name = "myec2instance"
        name = "suraj"
        department = "IT"
        project = "mars"
    }
}


