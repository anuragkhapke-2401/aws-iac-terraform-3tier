output "vpc_id" {
  value = aws_vpc.app_vpc.id
}
output "azs" {
  description = "Availability zones used in the VPC"
  value       = var.azs
}

output "vpc_cidr" {
  value = aws_vpc.app_vpc.cidr_block
}

output "public_subnet_ids" {
  value = aws_subnet.public_subnet[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnet[*].id
}
