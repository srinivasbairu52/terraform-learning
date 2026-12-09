output "bucket_name" {
  description = "Name of the demo bucket."
  value       = aws_s3_bucket.demo.bucket
}
