variable "environment" {
  type = string
}

variable "retention_days" {
  type = number
}

variable "enable_alarm" {
  type = bool
}

resource "aws_cloudwatch_log_group" "api" {
  name              = "/orders/${var.environment}/api"
  retention_in_days = var.retention_days
}

resource "aws_cloudwatch_log_metric_filter" "errors" {
  name           = "orders-${var.environment}-errors"
  log_group_name = aws_cloudwatch_log_group.api.name
  pattern        = "ERROR"

  metric_transformation {
    name      = "ErrorCount"
    namespace = "Orders/${var.environment}"
    value     = "1"
  }
}

resource "aws_cloudwatch_metric_alarm" "errors" {
  count = var.enable_alarm ? 1 : 0

  alarm_name          = "orders-${var.environment}-errors"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "ErrorCount"
  namespace           = "Orders/${var.environment}"
  period              = 300
  statistic           = "Sum"
  threshold           = 5
  treat_missing_data  = "notBreaching"
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.api.name
}
