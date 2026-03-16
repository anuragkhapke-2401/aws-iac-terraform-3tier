output "efs_id" {

  description = "EFS File System ID"
  value       = aws_efs_file_system.app_efs.id
}

output "efs_dns_name" {

  description = "EFS DNS Name"
  value       = aws_efs_file_system.app_efs.dns_name
}

output "access_point_id" {

  description = "EFS Access Point ID"
  value       = aws_efs_access_point.app_efs_ap.id
}