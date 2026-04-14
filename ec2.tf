resource "random_pet" "suffix" {
  length = 2
}

resource "aws_instance" "this" {
  ami           = var.ec2_ami
  instance_type = var.ec2_instance_type

  tags = {
    Name = "${var.name_prefix}-${random_pet.suffix.id}"
  }
}

