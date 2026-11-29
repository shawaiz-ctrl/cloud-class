resource "aws_vpc" "production-vpc" {
  cidr_block       = var.vpc_cidr_block
  instance_tenancy = "default"

  tags = {
    Name = "production-vpc"
  }
}