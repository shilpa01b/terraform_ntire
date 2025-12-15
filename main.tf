resource "aws_vpc" "nteir" {
  cidr_block           = var.aws_vpc.cidr_block
  instance_tenancy     = var.aws_vpc.instance_tenancy
  enable_dns_support   = true # Consider enabling DNS support for private subnets
  enable_dns_hostnames = var.aws_vpc.enable_dns_hostnames
  tags                 = var.aws_vpc.tags
}
resource "aws_subnet" "public" {
  count             = length(var.public_subnet_info)
  vpc_id            = aws_vpc.nteir.id
  cidr_block        = var.public_subnet_info[count.index].cidr
  availability_zone = var.public_subnet_info[count.index].az
  depends_on        = [aws_vpc.nteir]
  tags              = var.public_subnet_info[count.index].tags
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnet_info)
  vpc_id            = aws_vpc.nteir.id
  cidr_block        = var.private_subnet_info[count.index].cidr
  availability_zone = var.private_subnet_info[count.index].az
  depends_on        = [aws_vpc.nteir]
  tags              = var.private_subnet_info[count.index].tags
}
# internet gateway
resource "aws_internet_gateway" "gw" {
  # condition apply
  count  = local.public_subnet ? 1 : 0 # public subnet
  vpc_id = aws_vpc.nteir.id

  tags = {
    Name = "ntiergw"
  }
}

# public route table

resource "aws_route_table" "public" {
  count  = local.public_subnet ? 1 : 0 # public subnet
  vpc_id = aws_vpc.nteir.id
  tags = {
    Name = "public"
  }
}

# public route table association with public subnets

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnet_info)
  subnet_id      = aws_subnet.public[count.index].id # assign 4 public subnet to route table
  route_table_id = aws_route_table.public[0].id
  depends_on     = [aws_route_table.public, aws_subnet.public]
}

# create route with internet gateway within vpc

resource "aws_route" "public" {
  count                  = local.public_subnet ? 1 : 0
  route_table_id         = aws_route_table.public[0].id
  destination_cidr_block = local.anywhere
  gateway_id             = aws_internet_gateway.gw[0].id
}

# private route table

resource "aws_route_table" "private" {
  count  = local.private_subnet ? 1 : 0 # private subnet
  vpc_id = aws_vpc.nteir.id
  tags = {
    Name = "private"
  }
}
# private route table association with private subnets

resource "aws_route_table_association" "private" {
  count          = length(var.private_subnet_info)
  subnet_id      = aws_subnet.private[count.index].id #  assign 4 private subnet to route table
  route_table_id = aws_route_table.private[0].id
  depends_on     = [aws_route_table.private, aws_subnet.private]
}

