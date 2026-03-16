variable "name_prefix" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type = string
}

variable "iam_role_name" {
  description = "IAM role name that should access the secret"
  type        = string
}