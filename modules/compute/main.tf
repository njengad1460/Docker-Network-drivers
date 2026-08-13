data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = [var.ami_name_filter]
  }

  owners = var.ami_owners
}

// Using centralized security group provided via module.security

resource "aws_instance" "ec2-instance" {
  ami               = data.aws_ami.ubuntu.id
  instance_type     = var.instance_type
  vpc_security_group_ids = [var.security_group_id]
  subnet_id         = var.subnet_id
  count             = var.instance_count
  key_name          = var.key_name

  user_data = file("${path.module}/cloud-config.yaml")
  associate_public_ip_address = true

  tags = {
    Name = "docker-ec2-${count.index + 1}"
  }
}