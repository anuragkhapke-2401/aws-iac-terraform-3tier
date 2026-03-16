variable "private_subnets" {
  description = "Private subnet IDs for mount targets"
  type        = list(string)
}
variable "ec2_security_group" {
  description = "EC2 security group ID for EFS access"
  type        = string
}
variable "azs" {
  description = "Availability Zones"
  type        = list(string)
}
