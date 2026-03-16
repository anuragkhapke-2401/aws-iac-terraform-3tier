output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.rds.endpoint
}

output "rds_port" {
  description = "Database port"
  value       = aws_db_instance.rds.port
}

output "rds_instance_id" {
  description = "RDS instance id"
  value       = aws_db_instance.rds.id
}