output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.this.public_ip
}

output "app_url" {
  description = "URL of the vulnerable app"
  value       = "http://${aws_instance.this.public_ip}:${var.app_port}"
}