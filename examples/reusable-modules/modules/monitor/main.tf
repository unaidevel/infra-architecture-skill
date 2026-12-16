variable "queue_name" {
  type = string
}

variable "threshold" {
  type = number
}

resource "aws_cloudwatch_metric_alarm" "backlog" {
  alarm_name          = "${var.queue_name}-backlog"
  namespace           = "AWS/SQS"
  metric_name         = "ApproximateNumberOfMessagesVisible"
  dimensions          = { QueueName = var.queue_name }
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  period              = 60
  statistic           = "Maximum"
  threshold           = var.threshold
  treat_missing_data  = "notBreaching"
}
