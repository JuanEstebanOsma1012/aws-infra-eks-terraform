output "vpc_id" {
    description = "The ID of the VPC"
    value       = aws_vpc.main.id
}

output "subnet_ids" {
    description = "The ID of the Subnet"
    value       = aws_subnet.public[*].id
}