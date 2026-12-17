# 1. Create EC2 Key Pair
resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-my-infra-instance-key"
  public_key = file("${path.module}/tera-key-ec2.pub")
}

# 2. Default VPC
resource "aws_default_vpc" "default" {
}

# 3. Create Security Group
resource "aws_security_group" "my_sgrp" {
  name        = "${var.env}-my-sgrp"
  description = "Allows SSH and HTTP traffic"
  vpc_id      = aws_default_vpc.default.id

  # SSH Ingress Rule
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH"
  }

  # HTTP Ingress Rule
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP"
  }

  # Outbound Traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-my-sgrp"
  }
}

# 4. Create EC2 Instance
resource "aws_instance" "my_instance" {
  count         = var.instance_count
  ami           = var.ec2_ami_id
  instance_type = var.aws_ec2_instance

  key_name = aws_key_pair.my_key.key_name

  vpc_security_group_ids = [
    aws_security_group.my_sgrp.id
  ]

  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.env}-infra-app-ec2"
    Environment = var.env
  }
}