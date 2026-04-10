variable "sql_database_name" {
  description = "The name of the SQL Database"
  type        = string
}

variable "sql_server_name" {
  description = "The name of the SQL Server where the database will be created"
  type        = string  
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the SQL Database"
  type        = string
}

variable "location" {
  description = "The location where the SQL Database will be created"
  type        = string
}

variable "sql_server_id" {
  description = "The ID of the SQL Server where the database will be created"
  type        = string
}


