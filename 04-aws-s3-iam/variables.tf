variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "bucket_prefix" {
  type        = string
  description = "Globally unique prefix for the bucket."
  default     = "tf-learning-secure"
}
