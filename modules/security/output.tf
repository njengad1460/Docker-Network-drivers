output "aws_security_group" {
  value = aws_security_group.ssh.id
  description = "exported valus for the ssh security group for the ec2"
}