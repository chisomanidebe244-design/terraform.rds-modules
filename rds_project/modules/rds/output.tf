output "db_instance_id" {
  value = aws_db_instance.my_db_instance.id
}
output "db_instance_endpoint" {
  value = aws_db_instance.my_db_instance.endpoint
}
output "db_instance_port" {
  value = aws_db_instance.my_db_instance.port
}
output "db_instance_security_group_id" {
  value = aws_security_group.rds_security_group.id
}
output "ec2_security_group_id" {
  value = aws_security_group.ec2_security_group.id
}