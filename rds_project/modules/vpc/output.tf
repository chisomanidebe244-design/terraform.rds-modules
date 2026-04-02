output "aws_vpc_id" {
  value = aws_vpc.my_vpc.id
}
output "public_subnet_ids" {
  value = aws_subnet.ec2public_subnet[*].id
}
output "rds_private_subnet_ids" {
  value = aws_subnet.rdsprivate_subnet[*].id
}
