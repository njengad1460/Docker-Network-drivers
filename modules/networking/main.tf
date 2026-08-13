resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "docker-vpc"
  }
}

#IGW
resource "aws_internet_gateway" "main-igw" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "Internet-gateway-for-the-main-vpc"
  }
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.1.0/24"

    map_public_ip_on_launch = true
}

resource "aws_route_table" "public-route" {
    vpc_id = aws_vpc.main.id
    route = {
        cidr = "0.0.0.0/0"
        gateway = aws_internet_gateway.main-igw.id
    }
}

resource "aws_route_table_association" "public" {
  subnet_id = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public-route.id
}