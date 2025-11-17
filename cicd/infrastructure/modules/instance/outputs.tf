output "instance_ip" {
    description = "The public IP address of the instance"
    value       = aws_instance.web_server.public_ip
}