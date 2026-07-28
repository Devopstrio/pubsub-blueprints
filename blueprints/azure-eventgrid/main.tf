terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "eventgrid_rg" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Devopstrio-OpenTofu"
  }
}

resource "azurerm_eventgrid_topic" "event_topic" {
  name                = var.eventgrid_topic_name
  location            = azurerm_resource_group.eventgrid_rg.location
  resource_group_name = azurerm_resource_group.eventgrid_rg.name

  tags = {
    Environment = var.environment
    ManagedBy   = "Devopstrio-OpenTofu"
  }
}
