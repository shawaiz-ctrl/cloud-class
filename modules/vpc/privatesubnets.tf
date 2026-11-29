#========================Private Subnets ========================

resource "aws_subnet" "production-vpc-private-subnet-1" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "production-vpc-private-subnet-1"
  }
}

resource "aws_subnet" "production-vpc-private-subnet-2" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "production-vpc-private-subnet-2"
  }
}

resource "aws_subnet" "production-vpc-private-subnet-3" {
  depends_on        = [aws_vpc.production-vpc]
  vpc_id            = aws_vpc.production-vpc.id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "us-east-1c"

  tags = {
    Name = "production-vpc-private-subnet-3"
  }
}



resource "aws_route_table" "production-vpc-private-route-table" {
  vpc_id = aws_vpc.production-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.productuion-nat-gw.id
  }

  tags = {
    Name = "production-vpc-private-route-table"
  }
}

resource "aws_route_table_association" "production-vpc-private-rt-association-1" {
  subnet_id      = aws_subnet.production-vpc-private-subnet-1.id
  route_table_id = aws_route_table.production-vpc-private-route-table.id
}


resource "aws_route_table_association" "production-vpc-private-rt-association-2" {
  subnet_id      = aws_subnet.production-vpc-private-subnet-2.id
  route_table_id = aws_route_table.production-vpc-private-route-table.id
}


resource "aws_route_table_association" "production-vpc-private-rt-association-3" {
  subnet_id      = aws_subnet.production-vpc-private-subnet-3.id
  route_table_id = aws_route_table.production-vpc-private-route-table.id
}