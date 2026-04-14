resource "random_pet" "suffix" {
  length = 2
}

resource "aws_instance" "this" {
  ami           = var.ec2_ami
  instance_type = var.ec2_instance_type

  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.instance.id]

  associate_public_ip_address = true

  tags = {
    Name = "${var.name_prefix}-${random_pet.suffix.id}"
  }
}
