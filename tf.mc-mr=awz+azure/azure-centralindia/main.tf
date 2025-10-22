terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "assets_rg" {
  name     = "company-dev-rg-centralindia"
  location = "Central India"
}

resource "azurerm_storage_account" "assets_storage" {
  name                     = "cmpnydvastscntrlindia"  # Unique, lowercase
  resource_group_name      = azurerm_resource_group.assets_rg.name
  location                 = azurerm_resource_group.assets_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"  # Locally redundant, low-cost

  tags = {
    project = "multicloud-foundation"
    owner   = "suvrajeetbanerjee"
    env     = "dev"
  }
}
