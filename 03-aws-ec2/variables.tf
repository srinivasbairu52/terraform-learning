variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type; choose an eligible low-cost type for your account."
  default     = "t3.micro"
}
