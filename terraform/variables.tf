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

variable "ami2" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-0b9bchdcbb81396507"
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
    Name       = "terraform-practice-ec2"
    name       = "sujit"
    department = "IT"
    project    = "mars"

  }
}
