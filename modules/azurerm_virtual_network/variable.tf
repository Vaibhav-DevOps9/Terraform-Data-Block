variable "virtual_network_name" {
    description = "Name of the Virtual Network"
    type = string
}

variable "virtual_network_location" {
    description = "Location of the Virtual Network"
    type = string
}
variable "virtual_network_address_space" {
    description = "Address Space of the Virtual Network"
    type = list(string)
}
variable "virtual_network_dns_servers" {
    description = "DNS Servers of the Virtual Network"
    type = list(string)
}
variable "resource_group_name" {
  description = "Name of the RG"
  type = string
}