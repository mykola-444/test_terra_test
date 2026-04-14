variable "aws_region" {
  type        = string
  description = "AWS region to deploy into."
  default     = "eu-central-1"
}

variable "name_prefix" {
  type        = string
  description = "Prefix used for resource names."
  default     = "external-project"
}

variable "ec2_ami" {
  type        = string
  description = "AMI id for EC2 instance (region-specific)."
}

variable "ec2_instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}

