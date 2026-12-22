# ---------------------------------------------------------------
# Outputs shown after "terraform apply"
# ---------------------------------------------------------------
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "ec2_web_url" {
  description = "URL of the Apache test page"
  value       = "http://${aws_instance.web.public_ip}"
}

output "rds_endpoint" {
  description = "Connection endpoint of the MySQL RDS instance"
  value       = aws_db_instance.mysql.endpoint
}

output "rds_db_name" {
  description = "Database name inside MySQL"
  value       = aws_db_instance.mysql.db_name
}

output "rds_password" {
  description = "Generated master password (view with: terraform output rds_password)"
  value       = random_password.db.result
  sensitive   = true
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.assets.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.assets.arn
}
