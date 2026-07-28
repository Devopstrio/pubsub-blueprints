variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS deployment region"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Deployment environment name"
}

variable "sns_topic_name" {
  type        = string
  default     = "devopstrio-event-bus-topic"
  description = "Name of the SNS Topic"
}

variable "sqs_queue_name" {
  type        = string
  default     = "devopstrio-event-bus-queue"
  description = "Name of the SQS Queue"
}
