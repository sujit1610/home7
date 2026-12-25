terraform {
  backend "s3" {
    bucket = "terra-state1c"
    key    = "terraform.tfsate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags

}

output "instance_id" {
  value       = aws_instance.myec2.id
  description = "The ID of created EC2 instance"
}
output "instance_public_id" {
  value       = aws_instance.myec2.public_ip
  description = "The public IP of created EC2 instance"
}

variable "type" {
  type        = string
  description = "Type of instance to be created"
  default     = "t3.micro"
}
variable "region" {
  type        = string
  description = "Region where the instance will be created"
  default     = "us-east-1"
}
variable "key_name" {
  type        = string
  description = "Name of the key pair to be used for the instance"
  default     = "ram-key"
}
variable "ami" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-0b9649a2b81396507"
}
variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of VPC security group IDs to be associated with the instance"
  default     = ["sg-069e3eb70c006d5b3"]
}
variable "tags" {
  type        = map(string)
  description = "Tags to be applied to the instance"
  default = {
    Name       = "myec2instance"
    name       = "sujit"
    department = "IT"
    project    = "mars"

  }
}
