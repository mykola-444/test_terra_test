output "aws_region" {
  value       = var.aws_region
  description = "AWS region used."
}

output "ec2_instance_id" {
  value       = aws_instance.this.id
  description = "Created EC2 instance id."
}

output "s3_bucket_name" {
  value       = aws_s3_bucket.this.bucket
  description = "Created S3 bucket name."
}

