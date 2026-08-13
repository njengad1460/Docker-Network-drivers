output "instance_ids" {
  value = aws_instance.ec2-instance.*.id
}

output "instance_public_ips" {
  description = "Public IPs of created instances"
  value       = aws_instance.ec2-instance.*.public_ip
}