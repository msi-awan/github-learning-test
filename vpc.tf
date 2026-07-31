# CREATE VPC
resource "aws_vpc" "vpc_test" {
  cidr_block = var.cidr_vpc

  tags = merge(var.tags_general,
    { Name = "vpc-test"
  })
}


# CREATE SUBNET PUBLIC
resource "aws_subnet" "public_subnet_a" {
  vpc_id     = aws_vpc.vpc_test.id
  cidr_block = var.ip_subnet_public_a

  availability_zone = "ap-southeast-3a"

  tags = merge(var.tags_general, {
    Name = "public-subnet-web-a"

  })
}

resource "aws_subnet" "public_subnet_b" {
  vpc_id     = aws_vpc.vpc_test.id
  cidr_block = var.ip_subnet_public_b

  availability_zone = "ap-southeast-3b"

  tags = merge(var.tags_general, {
    Name = "public-subnet-web-b"

  })
}

# CREATE SUBNET PRIVATE
resource "aws_subnet" "private_subnet_a" {
  vpc_id     = aws_vpc.vpc_test.id
  cidr_block = var.ip_subnet_private_a

  availability_zone = "ap-southeast-3a"

  tags = merge(var.tags_general, {
    Name = "private-subnet-app-a"
  })
}

resource "aws_subnet" "private_subnet_b" {
  vpc_id     = aws_vpc.vpc_test.id
  cidr_block = var.ip_subnet_private_b

  availability_zone = "ap-southeast-3b"

  tags = merge(var.tags_general, {
    Name = "private-subnet-app-b"

  })
}

# CREATE INTERNET GATEWAY

resource "aws_internet_gateway" "igw_app_a" {
  vpc_id = aws_vpc.vpc_test.id

  tags = {
    Name = "igw-app-a"

  }
}

# CREATE EIP 
resource "aws_eip" "eip_for_nat" {
  domain = "vpc"

  tags = {
    Name = "eip-for-nat"
  }
}

# CREATE NAT
resource "aws_nat_gateway" "nat_gw" {
  depends_on = [aws_subnet.public_subnet_a, aws_eip.eip_for_nat]

  allocation_id = aws_eip.eip_for_nat.id
  subnet_id     = aws_subnet.public_subnet_a.id

  tags = {
    Name = "natgw-app-a"
  }
}


# CREATE ROUTE TABLE
resource "aws_route_table" "public_rtb" {
  vpc_id = aws_vpc.vpc_test.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_app_a.id
  }

  tags = {
    Name = "public-rtb"
  }
}

resource "aws_route_table" "private_rtb_a" {
  vpc_id = aws_vpc.vpc_test.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat_gw.id
  }

  tags = {
    Name = "private-rtb-a"
  }
}

resource "aws_route_table" "private_rtb_b" {
  vpc_id = aws_vpc.vpc_test.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat_gw.id
  }

  tags = {
    Name = "private-rtb-b"
  }
}

# ASSOCIATION ROUTE TABLE
resource "aws_route_table_association" "public_association_rtb_a" {
  subnet_id      = aws_subnet.public_subnet_a.id
  route_table_id = aws_route_table.public_rtb.id
}
resource "aws_route_table_association" "public_association_rtb_b" {
  subnet_id      = aws_subnet.public_subnet_b.id
  route_table_id = aws_route_table.public_rtb.id
}

resource "aws_route_table_association" "private_association_rtb_a" {
  subnet_id      = aws_subnet.private_subnet_a.id
  route_table_id = aws_route_table.private_rtb_a.id
}

resource "aws_route_table_association" "private_association_rtb_b" {
  subnet_id      = aws_subnet.private_subnet_b.id
  route_table_id = aws_route_table.private_rtb_b.id
}
