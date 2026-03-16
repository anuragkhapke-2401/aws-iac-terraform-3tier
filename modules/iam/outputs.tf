output "instance_profile_name" {
  description = "Instance profile name used by EC2"
  value       = aws_iam_instance_profile.ec2_instance_profile.name
}
output "ec2_role_name" {
  value = aws_iam_role.ec2_role.name
}