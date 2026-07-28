output "eventgrid_topic_id" {
  value       = azurerm_eventgrid_topic.event_topic.id
  description = "Resource ID of the provisioned EventGrid Topic"
}

output "eventgrid_topic_endpoint" {
  value       = azurerm_eventgrid_topic.event_topic.endpoint
  description = "Endpoint of the provisioned EventGrid Topic"
}
