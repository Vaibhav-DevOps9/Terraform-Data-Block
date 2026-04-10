terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.60.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "cb91a69e-7618-4ba1-8cce-30ded8ad951f"
}