vpc_cidr = "10.0.0.0/16"

azs = [
  "eu-west-1a",
  "eu-west-1b"
]

public_subnet_cidr = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

private_subnet_cidr = [
  "10.0.3.0/24",
  "10.0.4.0/24",
  "10.0.5.0/24",
  "10.0.6.0/24"
]

s3_bucket_name = "app-bucket"

name_prefix = "app"

db_name = "appdb"
db_username = "admin"
db_password = "mypassword"

instance_class = "db.t3.micro"

multi_az = false