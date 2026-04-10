variable "sql_server_name" {
  description = "The name of the SQL Server"
  type        = string
}

variable "sql_server_admin_username" {
  description = "The administrator username for the SQL Server"
  type        = string
}

variable "sql_server_admin_password" {
  description = "The administrator password for the SQL Server"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the SQL Server"
  type        = string
}
variable "location" {
  description = "The location where the SQL Server will be created"
  type        = string
}