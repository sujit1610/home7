




data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  availability_zone = data.aws_availability_zones.available.names[0]
}

resource "aws_instance" "myec2" {
  count = 2
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone = local.availability_zone
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags

}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags

}

data "aws_ami" "myami" {
  most_recent = true
  owners      = ["099720109477"] // Canonical
  filter  {
    name   = "name"
    values = ["spiderman-*"]
  }
}

data "aws_security_group" "mysg" {
  filter {
    name   = "group-name"
    values = ["my-security-group"]
  }
  
}S
