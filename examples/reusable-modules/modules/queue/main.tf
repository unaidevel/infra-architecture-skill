variable "queue_name" {
  type = string
}

variable "retention_seconds" {
  type = number
}

resource "aws_sqs_queue" "jobs" {
  name                      = var.queue_name
  message_retention_seconds = var.retention_seconds
  sqs_managed_sse_enabled   = true
}

output "name" {
  value = aws_sqs_queue.jobs.name
}

output "arn" {
  value = aws_sqs_queue.jobs.arn
}
