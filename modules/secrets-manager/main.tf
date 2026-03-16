resource "aws_secretsmanager_secret" "app_secret" {

  name = "${var.name_prefix}-secret-${terraform.workspace}"

  tags = {
    Name = "${var.name_prefix}-secret-${terraform.workspace}"
  }
}

resource "aws_secretsmanager_secret_version" "app_secret_value" {

  secret_id = aws_secretsmanager_secret.app_secret.id

  secret_string = jsonencode({
    username = var.db_username
    password = var.db_password
  })
}

resource "aws_iam_policy" "secrets_access_policy" {
  name = "${var.name_prefix}-secrets-policy-${terraform.workspace}"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = aws_secretsmanager_secret.app_secret.arn
      }
    ]
  })
}
resource "aws_iam_role_policy_attachment" "attach_secrets_policy" {

  role       = var.iam_role_name
  policy_arn = aws_iam_policy.secrets_access_policy.arn
}