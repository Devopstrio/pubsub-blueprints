terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.50.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_sns_topic" "event_bus" {
  name              = var.sns_topic_name
  kms_master_key_id = "alias/aws/sns"

  tags = {
    Environment = var.environment
    ManagedBy   = "Devopstrio-OpenTofu"
  }
}

resource "aws_sqs_queue" "event_queue" {
  name                      = var.sqs_queue_name
  delay_seconds             = 0
  max_message_size          = 262144
  message_retention_seconds = 86400
  receive_wait_time_seconds = 10

  tags = {
    Environment = var.environment
    ManagedBy   = "Devopstrio-OpenTofu"
  }
}

resource "aws_sns_topic_subscription" "queue_subscription" {
  topic_arn = aws_sns_topic.event_bus.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.event_queue.arn
}
