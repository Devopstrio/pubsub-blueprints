variable "location" {
  type        = string
  default     = "westeurope"
  description = "Azure deployment location"
}

variable "resource_group_name" {
  type        = string
  default     = "rg-pubsub-production"
  description = "Resource Group Name"
}

variable "eventgrid_topic_name" {
  type        = string
  default     = "egt-devopstrio-pubsub"
  description = "EventGrid Topic Name"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Deployment Environment"
}
