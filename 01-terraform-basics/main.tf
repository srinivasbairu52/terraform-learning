resource "aws_s3_bucket" "demo" {
  bucket_prefix = "${var.project_name}-basics-"

  tags = {
    Name        = "${var.project_name}-basics"
    Environment = "learning"
  }
}
