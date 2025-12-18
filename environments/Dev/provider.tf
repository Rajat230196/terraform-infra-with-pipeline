terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rajat-Rg1"
    storage_account_name = "backendraj1"
    container_name       = "rajcontainer"
    key                  = "terraform.tfstate"
  }

}

provider "azurerm" {
  features {}
  subscription_id = "acd9510d-7e29-433d-8504-d10d34dba654"
}
