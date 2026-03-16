variable "vpc_id" {
  description = "vpc id"
  type        = string
}

variable "public_subnet_id" {
  description = "subnet id for public subnet"
  type        = list(string)
}
variable "alb_sg_id" {
  description = "security group id for alb"
  type        = string
}
