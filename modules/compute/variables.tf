variable "subnet_id" {
  description = "Subnet ID where EC2 instances will be launched"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for creating security group"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 3
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_name_filter" {
  description = "AMI name filter for the data lookup"
  type        = string
  default     = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
}

variable "ami_owners" {
  description = "List of AMI owners to filter by (Canonical)"
  type        = list(string)
  default     = ["099720109477"]
}

variable "key_name" {
  description = "Name of an existing AWS key pair to attach to instances"
  type        = string
  default     = "keypair-for-ec2-running-docker"
}

variable "security_group_id" {
  description = "Security group ID to attach to instances (from security module)"
  type        = string
}
