variable "vpc_cidr" {
    description = "Cidr block to be used by the vpc"
    type = string
    default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "pablic_subnet for the ec2 instances"
  type = string
}