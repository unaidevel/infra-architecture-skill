provider "aws" {
  region = "eu-west-1"
}

locals {
  zones = { a = "eu-west-1a", b = "eu-west-1b" }
}

resource "aws_vpc" "shop" {
  cidr_block           = "10.40.0.0/16"
  enable_dns_hostnames = true
}

resource "aws_subnet" "edge" {
  for_each = local.zones

  vpc_id            = aws_vpc.shop.id
  availability_zone = each.value
  cidr_block        = each.key == "a" ? "10.40.1.0/24" : "10.40.2.0/24"
}

resource "aws_subnet" "app" {
  for_each = local.zones

  vpc_id            = aws_vpc.shop.id
  availability_zone = each.value
  cidr_block        = each.key == "a" ? "10.40.11.0/24" : "10.40.12.0/24"
}

resource "aws_subnet" "db" {
  for_each = local.zones

  vpc_id            = aws_vpc.shop.id
  availability_zone = each.value
  cidr_block        = each.key == "a" ? "10.40.21.0/24" : "10.40.22.0/24"
}

resource "aws_internet_gateway" "edge" {
  vpc_id = aws_vpc.shop.id
}

resource "aws_route_table" "edge" {
  vpc_id = aws_vpc.shop.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.edge.id
  }
}

resource "aws_route_table_association" "edge" {
  for_each = aws_subnet.edge

  subnet_id      = each.value.id
  route_table_id = aws_route_table.edge.id
}
