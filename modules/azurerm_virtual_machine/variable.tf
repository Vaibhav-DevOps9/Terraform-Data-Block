variable "nic_frontend_name" {
  description = "Name of the Network Interface for the Frontend VM"
  type        = string
}

# variable "nic_backend_name" {
#   description = "Name of the Network Interface for the Backend VM"
#   type        = string
# }


variable "location" {
  description = "Location of the Virtual Machine"
  type        = string
}
variable "subnet_id" {
  description = "ID of the Subnet to which the Network Interface will be connected"
  type        = string
}
variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "vm_name" {
  description = "Name of the Virtual Machine"
  type        = string
}
variable "admin_password" {
  description = "Admin password for the Virtual Machine"
  type        = string
  sensitive   = true
}
variable "image_publisher" {
  description = "Publisher of the image to use for the Virtual Machine"
  type        = string
}
variable "image_offer" {
  description = "Offer of the image to use for the Virtual Machine"
  type        = string
}
variable "image_sku" {
  description = "SKU of the image to use for the Virtual Machine"
  type        = string
}
variable "image_version" {
  description = "Version of the image to use for the Virtual Machine"
  type        = string
}

variable "size" {
  description = "Size of the Virtual Machine"
  type        = string
}

variable "admin_username" {
  description = "Admin username for the Virtual Machine"
  type        = string
}

variable "pip_id" {
  description = "Public IP ID to associate with the Network Interface"
  type        = string
}

variable "subnet_name" {
  description = "Name of the Subnet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network"
  type        = string
}
