# ---------------- VPC ----------------

output "vpc_id" {
  value = module.app_vpc.vpc_id
}

output "vpc_cidr" {
  value = module.app_vpc.vpc_cidr
}

output "public_subnet_ids" {
  value = module.app_vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.app_vpc.private_subnet_ids
}

# ---------------- Security Groups ----------------

output "alb_sg_id" {
  value = module.app_security_group.alb_sg_id
}

output "ec2_sg_id" {
  value = module.app_security_group.ec2_sg_id
}

output "rds_sg_id" {
  value = module.app_security_group.rds_sg_id
}

# ---------------- ALB ----------------

output "alb_dns_name" {
  description = "Public DNS of ALB"
  value       = module.alb.alb_dns_name
}

output "alb_arn" {
  description = "ALB ARN"
  value       = module.alb.alb_arn
}

output "target_group_arn" {
  description = "Target group ARN"
  value       = module.alb.target_group_arn
}

# ---------------- IAM ----------------

output "instance_profile_name" {
  description = "EC2 instance profile"
  value       = module.iam.instance_profile_name
}

# ---------------- EC2 ----------------

output "ec2_instance_ids" {
  description = "IDs of all EC2 instances deployed"
  value       = module.ec2.instance_ids
}

output "ec2_private_ips" {
  description = "Private IP addresses of EC2 instances"
  value       = module.ec2.private_ips
}

output "ec2_public_ips" {
  description = "Public IP addresses of EC2 instances (should be empty for private subnets)"
  value       = module.ec2.public_ips
}

output "ec2_count" {
  description = "Number of EC2 instances deployed"
  value       = length(module.ec2.instance_ids)
}

# ---------------- S3 ----------------

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "s3_bucket_arn" {
  value = module.s3.bucket_arn
}

# ---------------- EFS ----------------

output "efs_id" {
  description = "EFS File System ID"
  value       = module.efs.efs_id
}

output "efs_dns_name" {
  description = "EFS DNS name"
  value       = module.efs.efs_dns_name
}

output "efs_access_point_id" {
  description = "EFS Access Point ID"
  value       = module.efs.access_point_id
}
output "secret_arn" {
  description = "ARN of the Secrets Manager secret"
  value       = module.secrets_manager.secret_arn
}

output "secret_name" {
  description = "Name of the Secrets Manager secret"
  value       = module.secrets_manager.secret_name
}
output "rds_endpoint" {
  description = "RDS endpoint address"
  value       = module.rds.rds_endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = module.rds.rds_port
}

output "rds_instance_id" {
  description = "RDS instance ID"
  value       = module.rds.rds_instance_id
}