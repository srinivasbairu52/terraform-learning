variable "aws_region" {
  description = "AWS region for this learning example."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short project identifier."
  type        = string
  default     = "terraform-learning"
}
