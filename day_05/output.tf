# Fetch the VPC ID from the created VPC resource.   
output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

# Fetch the public subnet ID from the created public subnet resource.
output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "env" {
  value = var.env
}