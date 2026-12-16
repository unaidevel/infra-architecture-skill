variable "database_host" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}

data "aws_iam_role" "runtime" {
  name = "orders-runtime"
}

resource "aws_lambda_function" "orders" {
  function_name = "orders"
  role          = data.aws_iam_role.runtime.arn
  runtime       = "python3.12"
  handler       = "app.handler"
  s3_bucket     = "example-orders-builds"
  s3_key        = "orders.zip"

  vpc_config {
    subnet_ids         = var.subnet_ids
    security_group_ids = [var.security_group_id]
  }

  environment {
    variables = { DB_HOST = var.database_host }
  }
}

resource "aws_lambda_permission" "alb" {
  statement_id  = "AllowOrdersALB"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.orders.function_name
  principal     = "elasticloadbalancing.amazonaws.com"
  source_arn    = var.target_group_arn
}

output "function_arn" {
  value = aws_lambda_function.orders.arn
}
