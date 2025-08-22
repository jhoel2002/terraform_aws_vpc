resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true

  tags = merge(
    var.common_tags,
    {
      Name = "${var.common_tags["Project"]}-vpc-${var.common_tags["Environment"]}"
      
    }
  )
}

resource "aws_subnet" "subnets_public" {
  for_each = local.pub_subnets_cidr

  vpc_id            = aws_vpc.vpc.id
  cidr_block        = each.value
  availability_zone = each.key

  tags = merge(
    var.common_tags,
    {
      Name = "${var.common_tags["Project"]}-subnet_public-${each.key}-${var.common_tags["Environment"]}"
    }
  )
}

resource "aws_subnet" "subnets_private" {
  for_each = local.pri_subnets_cidr

  vpc_id            = aws_vpc.vpc.id
  cidr_block        = each.value
  availability_zone = each.key

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-subnet_private-${each.key}-${var.common_tags["Environment"]}"
    }
  )
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-igw-${var.common_tags["Environment"]}"
    }
  )

  depends_on = [ aws_vpc.vpc ]
}

resource "aws_route_table" "route_public" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-route_public-${var.common_tags["Environment"]}"
    }
  )

  depends_on = [ aws_vpc.vpc ]
}

resource "aws_route_table_association" "public_association" {
  for_each = aws_subnet.subnets_public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.route_public.id
}

resource "aws_eip" "eip_nat" {
  domain = "vpc"

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-eip_nat-${var.common_tags["Environment"]}"
    }
  )
}

resource "aws_nat_gateway" "ngw" {
  allocation_id = aws_eip.eip_nat.id
  subnet_id = aws_subnet.subnets_public["${var.region}a"].id

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-ngw-${var.common_tags["Environment"]}"
    }
  )
}

resource "aws_route_table" "route_private" {
  vpc_id = aws_vpc.vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.ngw.id
    }

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.common_tags["Project"]}-route_private-${var.common_tags["Environment"]}"
    }
  )
}

resource "aws_route_table_association" "private_association" {
  for_each = aws_subnet.subnets_private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.route_private.id

}