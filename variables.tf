variable "vpc_cidr" {
  description = "cidr for vpc"
  type        = string
}

variable "azs" {
  description = "azs for high availability"
  type        = list(string)
}

variable "public_subnet_cidr" {
  description = "cidr for public subnet"
  type        = list(string)
}

variable "private_subnet_cidr" {
  description = "cidr for private subnet"
  type        = list(string)
}

variable "s3_bucket_name" {
  type = string
}

variable "name_prefix" {
  description = "Application name prefix"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  description = "Database master username"
  type        = string
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}

variable "instance_class" {
  description = "RDS instance type"
  type        = string
}

variable "multi_az" {
  description = "Enable Multi AZ"
  type        = bool
}