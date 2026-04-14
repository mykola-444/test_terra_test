resource "aws_s3_bucket" "this" {
  bucket = lower(replace("${var.name_prefix}-${random_pet.suffix.id}", "_", "-"))
}

