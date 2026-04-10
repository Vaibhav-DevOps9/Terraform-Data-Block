variable "subnet_name" {
  description = "Name of the Subnet"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Address Prefixes of the Subnet"
  type        = list(string)
}

variable "resource_group_name" {
  description = "Name of the RG"
  type        = string  
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network"
  type        = string
}

