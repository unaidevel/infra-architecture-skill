variable "certificate_arn" {
  type        = string
  description = "Regional certificate for the HTTPS listener."
}

variable "app_ami_id" {
  type        = string
  description = "Prebuilt application image listening on HTTP port 8080."
}

resource "aws_lb" "shop" {
  internal           = false
  load_balancer_type = "application"
  subnets            = [for subnet in aws_subnet.edge : subnet.id]
  security_groups    = [aws_security_group.tier["edge"].id]

  depends_on = [aws_route_table_association.edge]
}

resource "aws_lb_target_group" "app" {
  port     = 8080
  protocol = "HTTP"
  vpc_id   = aws_vpc.shop.id

  health_check {
    path = "/health"
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.shop.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn   = var.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}

resource "aws_instance" "app" {
  for_each = aws_subnet.app

  ami                         = var.app_ami_id
  instance_type               = "t3.micro"
  associate_public_ip_address = false
  subnet_id                   = each.value.id
  vpc_security_group_ids      = [aws_security_group.tier["app"].id]

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }
}

resource "aws_lb_target_group_attachment" "app" {
  for_each = aws_instance.app

  target_group_arn = aws_lb_target_group.app.arn
  target_id        = each.value.id
}

resource "aws_db_subnet_group" "shop" {
  subnet_ids = [for subnet in aws_subnet.db : subnet.id]
}

resource "aws_db_instance" "shop" {
  engine                      = "postgres"
  port                        = 5432
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  storage_encrypted           = true
  username                    = "shop_admin"
  manage_master_user_password = true
  multi_az                    = true
  publicly_accessible         = false
  db_subnet_group_name        = aws_db_subnet_group.shop.name
  vpc_security_group_ids      = [aws_security_group.tier["db"].id]
}

output "database_endpoint" {
  value = aws_db_instance.shop.endpoint
}
