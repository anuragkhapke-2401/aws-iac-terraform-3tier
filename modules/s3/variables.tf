variable "s3_bucket_name" {
  description = "Base name of the S3 bucket"
  type        = string
}

variable "iam_role_name" {
  description = "IAM role name that should access S3"
  type        = string
}