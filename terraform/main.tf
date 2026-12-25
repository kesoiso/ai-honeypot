terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "terraformstorage7274"
    container_name       = "tfstate"
    key                  = "ai-honeypot.tfstate"
  }
}

provider "azurerm" {
  features {}
}
resource "azurerm_resource_group" "decoy" {
  name     = "rg-decoy"
  location = "southafricanorth"

}
resource "azurerm_resource_group" "real" {
  name     = "rg-real"
  location = "southafricanorth"

}
module "decoy_network" {
  source              = "./modules/network"
  name_prefix         = "decoy"
  location            = azurerm_resource_group.decoy.location
  resource_group_name = azurerm_resource_group.decoy.name
  vnet_range          = "10.1.0.0/16"
  subnet_range        = "10.1.1.0/24"
  my_ip               = var.my_ip
  practice_tags = {
    project = "ai-honeypot"
    network = "decoy"
  }
}
module "real_network" {
  source              = "./modules/network"
  name_prefix         = "real"
  location            = azurerm_resource_group.real.location
  resource_group_name = azurerm_resource_group.real.name
  vnet_range          = "10.2.0.0/16"
  subnet_range        = "10.2.1.0/24"
  my_ip               = var.my_ip
  practice_tags = {
    project = "ai-honeypot"
    network = "real"
  }
}
module "decoy_vm" {
  source              = "./modules/vm"
  name_prefix         = "decoy"
  location            = azurerm_resource_group.decoy.location
  resource_group_name = azurerm_resource_group.decoy.name
  practice_tags = {
    project = "ai-honeypot"
    network = "decoy"

  }
  subnet_id      = module.decoy_network.subnet_id
  vm_count       = 1
  vm_size        = var.vm_size
  admin_user     = var.admin_user
  ssh_public_key = var.ssh_public_key

}

