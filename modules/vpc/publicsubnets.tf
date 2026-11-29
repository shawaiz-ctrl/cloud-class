
resource "aws_subnet" "production-vpc-public-subnet-1" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.1.0/24" #
  availability_zone = "us-east-1a" #

  tags = {
    Name = "production-vpc-public-subnet-1" #
  }
}

resource "aws_subnet" "production-vpc-public-subnet-2" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "production-vpc-public-subnet-2"
  }
}

resource "aws_subnet" "production-vpc-public-subnet-3" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1c"

  tags = {
    Name = "production-vpc-public-subnet-3"
  }
}

resource "aws_route_table" "production-vpc-public-route-table" {
  vpc_id = aws_vpc.production-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.production-igw.id
  }

  tags = {
    Name = "production-vpc-public-route-table"
  }
}

resource "aws_route_table_association" "production-vpc-public-rt-association-1" {
  subnet_id      = aws_subnet.production-vpc-public-subnet-1.id
  route_table_id = aws_route_table.production-vpc-public-route-table.id
}


resource "aws_route_table_association" "production-vpc-public-rt-association-2" {
  subnet_id      = aws_subnet.production-vpc-public-subnet-2.id
  route_table_id = aws_route_table.production-vpc-public-route-table.id
}


resource "aws_route_table_association" "production-vpc-public-rt-association-3" {
  subnet_id      = aws_subnet.production-vpc-public-subnet-3.id
  route_table_id = aws_route_table.production-vpc-public-route-table.id
}
