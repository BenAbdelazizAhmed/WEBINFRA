resource "aws_vpc" "vpc_infra" {
  cidr_block = "10.0.0.0/16"

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "my_vpc"
    ENV  = "DEV"
  }
}

data "aws_availability_zones" "zone_dispo" {
  state = "available"
}

resource "aws_subnet" "public_subnet_a" {
  vpc_id                  = aws_vpc.vpc_infra.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = data.aws_availability_zones.zone_dispo.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "public_subnet_a"
    ENV  = "DEV"
  }
}

resource "aws_subnet" "public_subnet_b" {
  vpc_id                  = aws_vpc.vpc_infra.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = data.aws_availability_zones.zone_dispo.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "public_subnet_b"
    ENV  = "DEV"
  }
}

resource "aws_subnet" "private_subnet_a" {
  vpc_id            = aws_vpc.vpc_infra.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = data.aws_availability_zones.zone_dispo.names[0]

  tags = {
    Name = "private_subnet_a"
    ENV  = "DEV"
  }
}

resource "aws_subnet" "private_subnet_b" {
  vpc_id            = aws_vpc.vpc_infra.id
  cidr_block        = "10.0.12.0/24"
  availability_zone = data.aws_availability_zones.zone_dispo.names[1]

  tags = {
    Name = "private_subnet_b"
    ENV  = "DEV"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc_infra.id

  tags = {
    Name = "internet_gateway"
    ENV  = "DEV"
  }
}

resource "aws_route_table" "table_routage_public" {
  vpc_id = aws_vpc.vpc_infra.id

  tags = {
    Name = "public_route_table"
    ENV  = "DEV"
  }
}

resource "aws_route" "route_internet" {
  route_table_id         = aws_route_table.table_routage_public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_subnet_a.id
  route_table_id = aws_route_table.table_routage_public.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_subnet_b.id
  route_table_id = aws_route_table.table_routage_public.id
}

resource "aws_eip" "elastic_ip_address_a" {
  domain = "vpc"

  tags = {
    Name = "elastic_ip_a"
    ENV  = "DEV"
  }
}

resource "aws_eip" "elastic_ip_address_b" {
  domain = "vpc"

  tags = {
    Name = "elastic_ip_b"
    ENV  = "DEV"
  }
}

resource "aws_nat_gateway" "nat_gateway_a" {
  allocation_id = aws_eip.elastic_ip_address_a.id
  subnet_id     = aws_subnet.public_subnet_a.id

  tags = {
    Name = "nat_gateway_a"
    ENV  = "DEV"
  }

  depends_on = [aws_internet_gateway.igw]
}

resource "aws_nat_gateway" "nat_gateway_b" {
  allocation_id = aws_eip.elastic_ip_address_b.id
  subnet_id     = aws_subnet.public_subnet_b.id

  tags = {
    Name = "nat_gateway_b"
    ENV  = "DEV"
  }

  depends_on = [aws_internet_gateway.igw]
}

resource "aws_route_table" "private_route_table_a" {
  vpc_id = aws_vpc.vpc_infra.id

  tags = {
    Name = "private_route_table_a"
    ENV  = "DEV"
  }
}

resource "aws_route_table" "private_route_table_b" {
  vpc_id = aws_vpc.vpc_infra.id

  tags = {
    Name = "private_route_table_b"
    ENV  = "DEV"
  }
}

resource "aws_route" "private_route_a" {
  route_table_id         = aws_route_table.private_route_table_a.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_gateway_a.id
}

resource "aws_route" "private_route_b" {
  route_table_id         = aws_route_table.private_route_table_b.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_gateway_b.id
}

resource "aws_route_table_association" "private_a" {
  subnet_id      = aws_subnet.private_subnet_a.id
  route_table_id = aws_route_table.private_route_table_a.id
}

resource "aws_route_table_association" "private_b" {
  subnet_id      = aws_subnet.private_subnet_b.id
  route_table_id = aws_route_table.private_route_table_b.id
}