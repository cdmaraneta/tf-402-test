# Copyright IBM Corp. 2020, 2024
# SPDX-License-Identifier: MPL-2.0

# The following configuration uses a provider which provisions [fake] resources
# to a fictitious cloud vendor called "Fake Web Services". Configuration for
# the fakewebservices provider can be found in provider.tf.
#
# After running the setup script (./scripts/setup.sh), feel free to change these
# resources and 'terraform apply' as much as you'd like! These resources are
# purely for demonstration and created in HCP Terraform, scoped to your HCP Terraform
# user account.
#
# To review the provider and documentation for the available resources and
# schemas, see: https://registry.terraform.io/providers/hashicorp/fakewebservices
#
# If you're looking for the configuration for the remote backend, you can find that
# in backend.tf.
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
  # subscription_id = "6e8e8fc1-c283-42f7-a2a5-ca0aca1e284f"
  # client_id       = var.client_id
  # client_secret   = var.client_secret
  # tenant_id       = var.tenant_id
}


resource "azurerm_resource_group" "main-rg-01" {
  name     = "az-rg-01-v2"
  location = "southeastasia"

}

# resource "fakewebservices_server" "servers" {
#   count = 2

#   name = "Server ${count.index + 1}"
#   type = "t2.micro"
#   vpc  = fakewebservices_vpc.primary_vpc.name
# }

# resource "fakewebservices_load_balancer" "primary_lb" {
#   name    = "Primary Load Balancer"
#   servers = fakewebservices_server.servers[*].name
# }

# resource "fakewebservices_database" "prod_db" {
#   name = "Production DB"
#   size = 256
# }
