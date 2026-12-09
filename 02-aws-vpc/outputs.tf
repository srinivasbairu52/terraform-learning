output "vpc_id" {
  value       = aws_vpc.main.id
  description = "Created VPC ID."
}

output "public_subnet_id" {
  value       = aws_subnet.public.id
  description = "Created public subnet ID."
}

output "web_security_group_id" {
  value       = aws_security_group.web.id
  description = "Created web security group ID."
}
