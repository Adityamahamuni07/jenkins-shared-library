# Public Subnet

resource "aws_subnet" "public" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.10.1.0/24"

  availability_zone = "ap-south-1a"

  map_public_ip_on_launch = true

  tags = {
    Name        = "public-subnet"
    Environment = var.environment
  }

}


# Private Subnet

resource "aws_subnet" "private" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.10.2.0/24"

  availability_zone = "ap-south-1b"

  map_public_ip_on_launch = false

  tags = {
    Name        = "private-subnet"
    Environment = var.environment
  }

}
