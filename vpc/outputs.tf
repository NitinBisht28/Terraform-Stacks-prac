output "vpc_id" {
  description = "ID of the VPC"

  value = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of Public Subnet"

  value = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of Private Subnet"

  value = aws_subnet.private.id
}

output "internet_gateway_id" {
  description = "ID of Internet Gateway"

  value = aws_internet_gateway.igw.id
}