resource "aws_instance" "app" {
  count                     = 2  # Only 2 instances, one per AZ
  ami                       = var.ami_id
  instance_type             = var.instance_type
  subnet_id                 = element(var.subnet_ids, count.index)  # Only first 2 subnets
  vpc_security_group_ids    = var.security_group_ids
  iam_instance_profile      = var.iam_instance_profile
  associate_public_ip_address = false   # Private subnets

  tags = merge(
    var.tags,
    {
      Name      = "${var.name_prefix}-ec2-${terraform.workspace}-${count.index + 1}"
      Workspace = terraform.workspace
      AZ        = element(var.azs, count.index)  # Only first 2 AZs
    }
  )
}

resource "aws_lb_target_group_attachment" "app_ec2_tg" {
  count = length(aws_instance.app)
  target_group_arn = var.target_group_arn
  target_id        = aws_instance.app[count.index].id
  port             = 80
}
