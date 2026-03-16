resource "aws_efs_file_system" "app_efs" {

  creation_token = "app-efs-token-${terraform.workspace}"

  encrypted = true

  tags = {
    Name = "app-efs-${terraform.workspace}"
  }
}

resource "aws_efs_access_point" "app_efs_ap" {

  file_system_id = aws_efs_file_system.app_efs.id

  posix_user {
    uid = 1000
    gid = 1000
  }

  root_directory {

    path = "/app"

    creation_info {
      owner_uid   = 1000
      owner_gid   = 1000
      permissions = "755"
    }
  }

  tags = {
    Name = "app-efs-ap-${terraform.workspace}"
  }
}

resource "aws_efs_mount_target" "app_efs_mt" {

  count = length(var.azs)

  file_system_id  = aws_efs_file_system.app_efs.id
  subnet_id       = var.private_subnets[count.index]
  security_groups = [var.ec2_security_group]
}