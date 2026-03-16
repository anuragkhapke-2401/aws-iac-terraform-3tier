variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs to deploy EC2 instances in (first 2 will be used for EC2)"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security groups to attach to EC2 instances"
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile with SSM permissions"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones (first 2 will be used for EC2)"
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "name_prefix" {
  type        = string
  description = "Prefix for EC2 instance names"
}
variable "target_group_arn" {
  type        = string
  description = "ARN of the ALB target group to attach EC2 instances to"
  
}
variable "efs_id" {
  description = "EFS file system ID"
  type        = string
}

variable "access_point_id" {
  description = "EFS access point ID"
  type        = string
}
