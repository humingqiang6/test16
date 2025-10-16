# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    # For AWS, Azure, GCP, etc.
  }
}

# Example virtual machine resource (using a generic format)
resource "null_resource" "virtual_machine" {
  # This is a placeholder as actual VM resources depend on the provider
  # For example, aws_instance, azurerm_virtual_machine, google_compute_instance
  triggers = {
    always_run = "${timestamp()}"
  }

  # Example using AWS as a provider (uncomment if using AWS)
  /*
  resource "aws_instance" "web" {
    ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
    instance_type = "t2.micro"

    tags = {
      Name = "ExampleInstance"
    }
  }
  */

  # Example using Azure as a provider (uncomment if using Azure)
  /*
  resource "azurerm_resource_group" "example" {
    name     = "example-resources"
    location = "West Europe"
  }

  resource "azurerm_virtual_machine" "main" {
    name                  = "main-vm"
    location              = azurerm_resource_group.example.location
    resource_group_name   = azurerm_resource_group.example.name
    vm_size               = "Standard_B1s"

    storage_os_disk {
      name              = "myosdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }

    os_profile {
      computer_name  = "hostname"
      admin_username = "testadmin"
      admin_password = "Password1234!"
    }

    os_profile_linux_config {}

    network_interface_ids = [
      # Reference to network interface
    ]
  }
  */
}

# Output the VM details
output "vm_id" {
  value = null_resource.virtual_machine.id
  description = "The ID of the created virtual machine"
}