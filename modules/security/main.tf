resource "aws_security_group" "ssh" {
    description = "security group to allow ssh and icmp and docker swam"
    vpc_id = var.vpc_id

    ingress  {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = -1
        to_port = -1
        protocol = "icmp"
        cidr_blocks = [ "0.0.0.0/0" ]

    }
    ingress {
        description = "Docker Swarm cluster management"
        from_port = 2377
        to_port   = 2377
        protocol  = "tcp"
        self      = true
    }
    ingress {
        description = "Docker Swarm node discovery (TCP)"
        from_port = 7946
        to_port   = 7946
        protocol  = "tcp"
        self      = true
    }
    ingress {
        description = "Docker Swarm node discovery (UDP)"
        from_port = 7946
        to_port   = 7946
        protocol  = "udp"
        self      = true
    }
    ingress {
        description = "Docker Swarm overlay network (VXLAN)"
        from_port = 4789
        to_port   = 4789
        protocol  = "udp"
        self      = true
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
}