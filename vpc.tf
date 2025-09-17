resource "aws_vpc" "vpc_paris" {
    cidr_block = var.vpc_paris_cidr
    tags = {
        Name = "VPC_paris"
    }
}

resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.vpc_paris.id
  cidr_block = var.subnets[0]
  map_public_ip_on_launch = true #diferencia a la privada de la publica, por defecto esta en false
  tags = {
    Name = "public-subnet-1"
  }
}

resource "aws_subnet" "private-subnet" {
  vpc_id = aws_vpc.vpc_paris.id
  cidr_block = var.subnets[1]
  tags = {
    Name = "private-subnet"
  }
  depends_on = [ aws_subnet.public-subnet ]
}



resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc_paris.id
  tags = {
    Name = "igw vpc paris"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpc_paris.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
    tags = {
    Name = "igw vpc paris"
  }
}

resource "aws_route_table_association" "public_route_table_asociation" {
  subnet_id = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.public_route_table.id
  
}

resource "aws_security_group" "security_group" {
  name = "public instance"
  description = "hola"
  vpc_id = aws_vpc.vpc_paris.id

  ingress {
    description = "fasd"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [var.ingres_cird]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}
