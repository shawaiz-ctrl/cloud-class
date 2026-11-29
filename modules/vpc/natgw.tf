resource "aws_eip" "production-vpc-eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "productuion-nat-gw" {
  allocation_id = aws_eip.production-vpc-eip.id
  subnet_id     = aws_subnet.production-vpc-public-subnet-1.id

  tags = {
    Name = "productuion-nat-gw"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.production-igw]
}