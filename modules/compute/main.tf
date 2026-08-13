data "aws_ami" "ubuntu" {
  # Filter specifically by the AMI ID
  filter {
    name   = "image-id"
    values = ["ami-0bdc7d025135d7b49"]
  }

  # Ensure we only get the exact ID we want (optional but safe)
  owners = ["self", "amazon"] # "self" for your account, "amazon" for official images
}

resource "aws_instance" "ec2-instance" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  security_groups = aws_security_group.id
  subnet_id = aws_subnet.public_subnet.id
  count = 3
}