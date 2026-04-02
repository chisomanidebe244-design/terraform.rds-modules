variable "ami_id" {
  description = "The ID of the AMI to use for the instance."
  type        = string
}
variable "instance_type" {
  description = "The type of instance to start."
  type        = string
}
variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in."
  type        = string
}
variable "security_group_ids" {
  description = "List of security group IDs to associate with the instance."
  type        = list(string)
}
variable "key_name" {
  description = "The name of the key pair to use for the instance."
  type        = string
}
variable "name" {
  description = "The name tag to assign to the instance."
  type        = string
}