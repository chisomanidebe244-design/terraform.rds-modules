variable "name" {
  description = "Name prefix for all resources"
  type        = string
}
variable "vpc_id" {
  description = "VPC ID where the RDS instance will be deployed"
  type        = string
}
variable "private_subnet_ids" {
  description = "List of private subnet IDs for the RDS instance"
  type        = list(string)
}
variable "allowed_cidr" {
  description = "CIDR block allowed to access the EC2 instances"
  type        = string
}
variable "allocated_storage" {
  description = "Allocated storage in GB for the RDS instance"
  type        = number
}
variable "engine" {
  description = "Database engine (e.g., mysql, postgres)"
  type        = string
}
variable "engine_version" {
  description = "Version of the database engine"
  type        = string
}
variable "instance_class" {
  description = "Instance class for the RDS instance (e.g., db.t3.micro)"
  type        = string
}
variable "db_name" {
  description = "Name of the database to create"
  type        = string
}
variable "username" {
  description = "Master username for the RDS instance"
  type        = string
}
variable "password" {
  description = "Master password for the RDS instance"
  type        = string
  sensitive   = true
}