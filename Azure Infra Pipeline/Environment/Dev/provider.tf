terraform {
    backend "azurerm" {
        resource_group_name = "rg-test"
        storage_account_name = "azurermtest123" 
        container_name = "devbackend"
        key = "dev.tfstate"
    }

    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~>5.16.0"
        }
    }
}

provider "azurerm" {
    features {}
}