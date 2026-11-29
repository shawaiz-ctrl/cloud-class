resource "aws_internet_gateway" "production-igw" {
  depends_on = [aws_vpc.production-vpc]
  vpc_id     = aws_vpc.production-vpc.id

  tags = {
    Name = "production-igw"
  }
}
