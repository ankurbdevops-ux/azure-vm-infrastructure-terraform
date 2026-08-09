terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }

  }
  backend "azurerm" {
    resource_group_name  = "infra_rg"
    storage_account_name = "infrasta"
    container_name       = "infrastate"
    key                  = "tfstatelz"


  }
}

provider "azurerm" {
  features {}
}

