resource "random_id" "bucket_suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "app_s3_bucket" {
  bucket = "${var.s3_bucket_name}-${terraform.workspace}-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "${var.s3_bucket_name}-${terraform.workspace}"
    Environment = terraform.workspace
  }
}

resource "aws_s3_bucket_public_access_block" "block_public_access" {
  bucket = aws_s3_bucket.app_s3_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_iam_policy" "app_s3_policy" {
  name        = "${var.s3_bucket_name}-policy-${terraform.workspace}"
  description = "Allow EC2 to access S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = "${aws_s3_bucket.app_s3_bucket.arn}/*"
      },
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = aws_s3_bucket.app_s3_bucket.arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "app_s3_policy_attachment" {
  role       = var.iam_role_name
  policy_arn = aws_iam_policy.app_s3_policy.arn
}