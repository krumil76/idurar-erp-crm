resource "aws_vpc" "idurar" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "idurar-vpc"
    Environment = "dev"
    Project     = "idurar"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.idurar.id
  cidr_block              = "10.20.1.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true

  tags = {
    Name    = "idurar-public-subnet"
    Project = "idurar"
  }
}

resource "aws_internet_gateway" "idurar" {
  vpc_id = aws_vpc.idurar.id

  tags = {
    Name    = "idurar-igw"
    Project = "idurar"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.idurar.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.idurar.id
  }

  tags = {
    Name    = "idurar-public-rt"
    Project = "idurar"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
