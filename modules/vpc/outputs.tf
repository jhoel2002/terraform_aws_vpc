output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "public_subnets_ids" {
  value = { for az, s in aws_subnet.subnets_public : az => s.id }
}

output "private_subnets_ids" {
  value = { for az, s in aws_subnet.subnets_private : az => s.id }
}