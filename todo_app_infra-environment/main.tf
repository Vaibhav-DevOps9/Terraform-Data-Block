module "resource_group" {
  source                  = "../modules/azurerm_resource_group"
  resource_group_name     = "rg-todo-app"
  resource_group_location = "centralindia"
}

module "virtual_network" {
  depends_on                    = [module.resource_group]
  source                        = "../modules/azurerm_virtual_network"
  virtual_network_name          = "vnet-todo-app"
  virtual_network_location      = "centralindia"
  resource_group_name           = "rg-todo-app"
  virtual_network_address_space = ["10.0.0.0/16"]
  virtual_network_dns_servers   = ["10.0.0.4"]
}

# Dard1- Backend Subnet and Frontend Subnet 2 baar create karna hai to 2 module banaye hai aur dono me alag alag subnet name aur address prefix diya hai  
# Agar 1 module me 2 subnet create karna hota to usme list of subnet name aur address prefix dena padta aur uske hisab se module me loop lagana padta


module "frontend_subnet" {
  depends_on              = [module.virtual_network]
  source                  = "../modules/azurerm_subnet"
  subnet_name             = "Frontend-snet-todo-app"
  resource_group_name     = "rg-todo-app"
  virtual_network_name    = "vnet-todo-app"
  subnet_address_prefixes = ["10.0.1.0/24"]
}

# module "backend_subnet" {
#   depends_on              = [module.virtual_network]
#   source                  = "../modules/azurerm_subnet"
#   subnet_name             = "Backend-snet-todo-app"
#   resource_group_name     = "rg-todo-app"
#   virtual_network_name    = "vnet-todo-app"
#   subnet_address_prefixes = ["10.0.2.0/24"]
# }

module "public_ip" {
  depends_on          = [module.resource_group]
  source              = "../modules/azurerm_public_ip"
  public_ip_name      = "pip-todo-app"
  resource_group_name = "rg-todo-app"
  location            = "centralindia"
}



# Dard2- Virtual Machine ke liye bhi 2 module banaye hai kyunki 2 virtual machine create karni hai aur dono me alag alag name, subnet id, nic name diya hai

module "frontend-linux_virtual_machine" {
  depends_on          = [module.frontend_subnet, module.public_ip]
  source              = "../modules/azurerm_virtual_machine"
  resource_group_name = "rg-todo-app"
  subnet_id           = "/subscriptions/9b1c8e5c-9d0a-4f1b-8c3e-7a2e5b6c8d9f/resourceGroups/rg-todo-app/providers/Microsoft.Network/virtualNetworks/vnet-todo-app/subnets/Frontend-snet-todo-app"
  pip_id = "/subscriptions/9b1c8e5c-9d0a-4f1b-8c3e-7a2e5b6c8d9f/resourceGroups/rg-todo-app/providers/Microsoft.Network/publicIPAddresses/pip-todo-app"
  size                = "Standard_B1s"
  admin_username      = "azureuser"
  admin_password      = "ChangeYourPassword123!"
  nic_frontend_name   = "nic-frontend-todo-app"
  location            = "centralindia"
  image_publisher     = "Canonical"
  image_offer         = "UbuntuServer"
  image_sku           = "18.04-LTS"
  image_version       = "latest"
  vm_name             = "Frontend-vm-todo-app"
  virtual_network_name = "vnet-todo-app"
  subnet_name = "Frontend-snet-todo-app"
}

# module "backend-linux_virtual_machine" {
#   depends_on = [ module.backend_subnet, module.public_ip ]
#   source = "../modules/azurerm_virtual_machine"
#   resource_group_name      = module.resource_group.resource_group_name
#   subnet_id                = module.backend_subnet.subnet_id
#  pip_id                   = module.public_ip.public_ip_id 
#   size                     = "Standard_B1s"
#   admin_username           = "azureuser"
#   admin_password           = "ChangeYourPassword123!"
#   nic_backend_name         = "nic-backend-todo-app"
#   location                  = module.resource_group.resource_group_location
#   image_publisher           = "Canonical"
#   image_offer               = "UbuntuServer"
#   image_sku                 = "18.04-LTS"
#   image_version             = "latest"
#   vm_name                     = "Backend-vm-todo-app"
# }

module "sql_server" {
  depends_on                = [module.resource_group]
  source                    = "../modules/azurerm_sql_server"
  sql_server_name           = "sqlsrv-todo-app"
  resource_group_name       = "rg-todo-app"
  location                  = "centralindia"
  sql_server_admin_username = "sqladminuser"
  sql_server_admin_password = "ChangeYourPassword123!"

}


# module "sql_database" {
#   depends_on          = [module.sql_server]
#   source              = "../modules/azurerm_sql_database"
#   sql_database_name   = "sqldb-todo-app"
#   resource_group_name = "rg-todo-app"
#   sql_server_name     = "sqlsrv-todo-app"
#   location            = "centralindia"
#   sql_server_id       = "hardcoded id"
# }





# module "network_security_group" {
#   depends_on = [ module.resource_group ]
#   source = "../modules/azurerm_network_security_group"
#   network_security_group_name = "nsg-todo-app"
#   resource_group_name         = module.resource_group.resource_group_name
#   location                    = module.resource_group.resource_group_location
# }
# module "nsg_rule_ssh" {
#   depends_on = [ module.network_security_group ]
#   source = "../modules/azurerm_network_security_rule"
#   network_security_group_name = module.network_security_group.network_security_group_name
#   resource_group_name         = module.resource_group.resource_group_name
#   security_rule_name          = "Allow-SSH"
#   priority                    = 100
#   direction                   = "Inbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = "22"
#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"
# }
# module "nsg_rule_http" {
#   depends_on = [ module.network_security_group ]
#   source = "../modules/azurerm_network_security_rule"
#   network_security_group_name = module.network_security_group.network_security_group_name
#   resource_group_name         = module.resource_group.resource_group_name
#   security_rule_name          = "Allow-HTTP"
#   priority                    = 200
#   direction                   = "Inbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = "80"
#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"
# }
# module "nsg_rule_https" {
#   depends_on = [ module.network_security_group ]
#   source = "../modules/azurerm_network_security_rule"
#   network_security_group_name = module.network_security_group.network_security_group_name
#   resource_group_name         = module.resource_group.resource_group_name
#   security_rule_name          = "Allow-HTTPS"
#   priority                    = 300
#   direction                   = "Inbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = "443"
#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"
# }
# module "frontend_subnet_nsg_association" {
#   depends_on = [ module.frontend_subnet, module.network_security_group ]
#   source = "../modules/azurerm_subnet_network_security_group_association"
#   subnet_id                     = module.frontend_subnet.subnet_id
#   network_security_group_id     = module.network_security_group.network_security_group_id
# }
# module "backend_subnet_nsg_association" {
#   depends_on = [ module.backend_subnet, module.network_security_group ]
#   source = "../modules/azurerm_subnet_network_security_group_association"
#   subnet_id                     = module.backend_subnet.subnet_id
#   network_security_group_id     = module.network_security_group.network_security_group_id
# }
# output "resource_group_name" {
#   value = module.resource_group.resource_group_name
# }
# output "virtual_network_name" {
#   value = module.virtual_network.virtual_network_name
# }
# output "frontend_subnet_id" {
#   value = module.frontend_subnet.subnet_id
# }
# output "backend_subnet_id" {
#   value = module.backend_subnet.subnet_id
# }
# output "network_security_group_name" {
#   value = module.network_security_group.network_security_group_name
# }
# output "network_security_group_id" {
#   value = module.network_security_group.network_security_group_id
# }


