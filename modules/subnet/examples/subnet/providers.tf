terraform {
  required_version = ">= 1.12.0"

  required_providers {
    azapi = {
      source  = "azure/azapi"
      version = "~> 2.12"
    }
  }

  backend "azurerm" {}
}

provider "azapi" {}
