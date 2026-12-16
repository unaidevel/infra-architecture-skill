resource "aws_security_group" "tier" {
  for_each = toset(["edge", "app", "db"])

  name   = "shop-${each.key}"
  vpc_id = aws_vpc.shop.id
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.tier["edge"].id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

locals {
  connections = {
    http     = { from = "edge", to = "app", port = 8080 }
    postgres = { from = "app", to = "db", port = 5432 }
  }
}

resource "aws_vpc_security_group_egress_rule" "outbound" {
  for_each = local.connections

  security_group_id            = aws_security_group.tier[each.value.from].id
  referenced_security_group_id = aws_security_group.tier[each.value.to].id
  ip_protocol                  = "tcp"
  from_port                    = each.value.port
  to_port                      = each.value.port
}

resource "aws_vpc_security_group_ingress_rule" "inbound" {
  for_each = local.connections

  security_group_id            = aws_security_group.tier[each.value.to].id
  referenced_security_group_id = aws_security_group.tier[each.value.from].id
  ip_protocol                  = "tcp"
  from_port                    = each.value.port
  to_port                      = each.value.port
}
