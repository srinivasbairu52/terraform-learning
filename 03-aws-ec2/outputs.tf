output "instance_id" {
  value       = aws_instance.demo.id
  description = "EC2 instance ID."
}

output "private_ip" {
  value       = aws_instance.demo.private_ip
  description = "Private IP address."
}
