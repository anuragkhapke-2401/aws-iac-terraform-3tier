resource "aws_security_group" "alb_sg" {
  #HTTP from internet
  name        = "alb-sg-${terraform.workspace}"
  vpc_id      = var.vpc_id
  description = "Allow HTTP from internet"
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #HTTPS from internet  

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "alb-sg-${terraform.workspace}"
  }

}

resource "aws_security_group" "ec2_security_group" {
  #Allow SSH from internet and HTTP from ALB security group
  name        = "ec2-sg-${terraform.workspace}"
  vpc_id      = var.vpc_id
  description = "Allow SSH from internet and HTTP from ALB security group"

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  ingress {
    from_port = 2049
    to_port   = 2049
    protocol  = "tcp"
    self      = true
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-sg-${terraform.workspace}"
  }
}

resource "aws_security_group" "rds_security_group" {
  vpc_id      = var.vpc_id
  name        = "rds-sg-${terraform.workspace}"
  description = "Allow MySQL from EC2 security group"

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_security_group.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-sg-${terraform.workspace}"
  }
}

