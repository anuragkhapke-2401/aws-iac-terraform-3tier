variable "vpc_cidr" {
  description = "cidr for vpc"
  type        = string
}
variable "azs" {
  description = "availability zones"
  type        = list(string)
}
variable "public_subnet_cidr" {
  description = "public subnet cidr"
  type        = list(string)
}
variable "private_subnet_cidr" {
  description = "private subnet cidr"
  type        = list(string)
}
