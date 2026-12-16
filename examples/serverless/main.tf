provider "aws" {
  region = "eu-west-1"
}

variable "handler_image_uri" {
  description = "Lambda container image in ECR."
  type        = string
}

resource "aws_sqs_queue" "failed" {
  name                      = "invoice-failures"
  message_retention_seconds = 1209600
  sqs_managed_sse_enabled   = true
}

resource "aws_sqs_queue" "invoices" {
  name                       = "invoices"
  visibility_timeout_seconds = 180
  sqs_managed_sse_enabled    = true
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.failed.arn
    maxReceiveCount     = 5
  })
}

resource "aws_sns_topic" "billing" {
  name = "billing-events"
}

resource "aws_sqs_queue_policy" "billing" {
  queue_url = aws_sqs_queue.invoices.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "sns.amazonaws.com" }
      Action    = "sqs:SendMessage"
      Resource  = aws_sqs_queue.invoices.arn
      Condition = { ArnEquals = { "aws:SourceArn" = aws_sns_topic.billing.arn } }
    }]
  })
}

resource "aws_sns_topic_subscription" "invoices" {
  topic_arn = aws_sns_topic.billing.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.invoices.arn
  filter_policy = jsonencode({
    event = ["invoice.created"]
  })

  depends_on = [aws_sqs_queue_policy.billing]
}

resource "aws_iam_role" "worker" {
  name = "invoice-worker"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "poll" {
  role = aws_iam_role.worker.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["sqs:ReceiveMessage", "sqs:DeleteMessage", "sqs:GetQueueAttributes"]
      Resource = aws_sqs_queue.invoices.arn
    }]
  })
}

resource "aws_lambda_function" "worker" {
  function_name = "invoice-worker"
  package_type  = "Image"
  image_uri     = var.handler_image_uri
  role          = aws_iam_role.worker.arn
  timeout       = 30
}

resource "aws_lambda_event_source_mapping" "invoices" {
  event_source_arn = aws_sqs_queue.invoices.arn
  function_name    = aws_lambda_function.worker.arn
  batch_size       = 5

  depends_on = [aws_iam_role_policy.poll]
}
