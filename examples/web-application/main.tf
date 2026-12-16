provider "aws" {
  region = "eu-west-1"
}

variable "subnet_ids" {
  type = list(string)
}

variable "lb_group_id" {
  type = string
}

variable "function_group_id" {
  type = string
}

variable "db_group_id" {
  type = string
}

resource "aws_lb" "internal" {
  name               = "orders-internal"
  internal           = true
  load_balancer_type = "application"
  subnets            = var.subnet_ids
  security_groups    = [var.lb_group_id]
}

resource "aws_lb_target_group" "orders" {
  name        = "orders-handler"
  target_type = "lambda"
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.internal.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.orders.arn
  }
}

resource "aws_db_subnet_group" "orders" {
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "orders" {
  identifier                  = "orders"
  engine                      = "postgres"
  port                        = 5432
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  username                    = "orders_admin"
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.orders.name
  vpc_security_group_ids      = [var.db_group_id]
  publicly_accessible         = false
  storage_encrypted           = true
}

module "api" {
  source = "./api"

  subnet_ids        = var.subnet_ids
  security_group_id = var.function_group_id
  database_host     = aws_db_instance.orders.address
  target_group_arn  = aws_lb_target_group.orders.arn
}

resource "aws_lb_target_group_attachment" "api" {
  target_group_arn = aws_lb_target_group.orders.arn
  target_id        = module.api.function_arn

  depends_on = [module.api]
}

resource "aws_vpc_security_group_ingress_rule" "postgres" {
  security_group_id            = var.db_group_id
  referenced_security_group_id = var.function_group_id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}
