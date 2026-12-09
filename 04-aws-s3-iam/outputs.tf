output "bucket_name" {
  value       = aws_s3_bucket.data.bucket
  description = "Created bucket name."
}
