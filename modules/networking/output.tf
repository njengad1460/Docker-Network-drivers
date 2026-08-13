output "vpc_id" {
  value = aws_vpc.main.id
  description = "main-vpc-id"
}

output "public_subnet" {
  value = aws_subnet.public_subnet.id
}