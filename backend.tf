terraform {
  backend "s3" {
    bucket         = "terraform-3tire-project-bucket"
    key            = "3tier/terraform.tfstate"
    region         = "eu-north-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
