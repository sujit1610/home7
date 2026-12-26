




data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  availability_zone = data.aws_availability_zones.available.names[0]
}

resource "aws_instance" "myec2" {
  count                  = 2
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone      = local.availability_zone
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = aws.security_group.mysg.id
  tags                   = var.tags
  depends_on = [aws_security_group.mysg]
}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags

}

resource "aws_security_group" "mysg" {
  vpc_id = vpc-06cd4005057e3fb14
  name = "my-security-group"
  description = "my security group"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  } 
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}
}

data "aws_ami" "myami" {
  most_recent = true
  owners      = ["099720109477"] // Canonical
  filter {
    name   = "name"
    values = ["spiderman-*"]
  }
}

data "aws_security_group" "mysg" {
  filter {
    name   = "group-name"
    values = ["my-security-group"]
  }

}
