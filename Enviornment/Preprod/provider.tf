terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }

  }
  backend "azurerm" {
    resource_group_name  = "Noor_rg"
    storage_account_name = "storagenoor"
    container_name       = "nooreric"
    key                  = "tfstatelz"


  }
}

provider "azurerm" {
  features {}
}

