output "security_group_id" {
  value       = aws_security_group.ssh.id
  description = "Security group id for SSH/ICMP"
}