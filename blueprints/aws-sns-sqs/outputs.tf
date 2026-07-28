output "sns_topic_arn" {
  value       = aws_sns_topic.event_bus.arn
  description = "ARN of the provisioned SNS Topic"
}

output "sqs_queue_url" {
  value       = aws_sqs_queue.event_queue.id
  description = "URL of the provisioned SQS Queue"
}
