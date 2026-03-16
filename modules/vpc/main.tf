resource "aws_vpc" "app_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "app-vpc-${terraform.workspace}"
  }
}
# Public subnets
resource "aws_subnet" "public_subnet" {
  count = length(var.public_subnet_cidr)

  vpc_id            = aws_vpc.app_vpc.id
  cidr_block        = var.public_subnet_cidr[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "public-subnet-${count.index + 1}-${terraform.workspace}"
  }
}

# Private subnets
resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet_cidr)

  vpc_id            = aws_vpc.app_vpc.id
  cidr_block        = var.private_subnet_cidr[count.index]
  availability_zone = element(var.azs, count.index % length(var.azs))

  tags = {
    Name = "private-subnet-${count.index + 1}-${terraform.workspace}"
  }
}

resource "aws_internet_gateway" "app_igw" {
  vpc_id = aws_vpc.app_vpc.id
  tags = {
    Name = "app-igw-${terraform.workspace}"
  }
}

resource "aws_eip" "name" {
  domain = "vpc"
  tags = {
    Name = "nat-eip-${terraform.workspace}"
  }
}

resource "aws_nat_gateway" "app_nat_gateway" {
  allocation_id = aws_eip.name.id
  subnet_id     = aws_subnet.public_subnet[0].id
  depends_on    = [aws_internet_gateway.app_igw]
  tags = {
    Name = "app-nat-gateway-${terraform.workspace}"

  }
}

resource "aws_route_table" "app_public_rt" {
  vpc_id = aws_vpc.app_vpc.id
  tags = {
    Name = "app-public-route-table-${terraform.workspace}"
  }
}

resource "aws_route" "app_public_route" {
  route_table_id         = aws_route_table.app_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.app_igw.id
}

resource "aws_route_table_association" "app_public_rta" {
  count          = length(var.public_subnet_cidr)
  route_table_id = aws_route_table.app_public_rt.id
  subnet_id      = aws_subnet.public_subnet[count.index].id
}

resource "aws_route_table" "app_private_rt" {
  vpc_id = aws_vpc.app_vpc.id
  tags = {
    Name = "app-private-route-table-${terraform.workspace}"
  }

}

resource "aws_route" "app_private_route" {
  route_table_id         = aws_route_table.app_private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.app_nat_gateway.id
}

resource "aws_route_table_association" "app_private_rta" {
  count          = length(var.private_subnet_cidr)
  route_table_id = aws_route_table.app_private_rt.id
  subnet_id      = aws_subnet.private_subnet[count.index].id
}

