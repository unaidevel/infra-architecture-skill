provider "aws" {
  region = "eu-west-1"
}

data "aws_vpc" "shared" {
  filter {
    name   = "tag:Name"
    values = ["red-compartida"]
  }
}

locals {
  subnets = {
    app_a = { zone = "eu-west-1a", cidr = "10.44.1.0/24" }
    app_b = { zone = "eu-west-1b", cidr = "10.44.2.0/24" }
  }
}

resource "aws_subnet" "app" {
  for_each = local.subnets

  vpc_id            = data.aws_vpc.shared.id
  availability_zone = each.value.zone
  cidr_block        = each.value.cidr
}

resource "aws_security_group" "front" {
  name   = "entrada-web"
  vpc_id = data.aws_vpc.shared.id
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.front.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

output "subnet_ids" {
  value = { for key, subnet in aws_subnet.app : key => subnet.id }
}
