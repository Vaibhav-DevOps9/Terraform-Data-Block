data "azurerm_subnet" "name" {
  name                 = var.subnet_name                      #3) phir data block subnet ke andar jaaega
  resource_group_name  = var.resource_group_name              #1)  data block pehle resource group name ko reference karna chahiye, isliye var.resource_group_name ko pehle define karna hoga
  virtual_network_name = var.virtual_network_name             #2) data block phir Vnet ke andar jaaega
}

resource "azurerm_network_interface" "nic_frontend" {
  name                = var.nic_frontend_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.pip_id     # Associate the public IP with the NIC  
  }
}

resource "azurerm_linux_virtual_machine" "frontend_vm" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.size
  admin_username      = var.admin_username
  admin_password = var.admin_password
  network_interface_ids = [                                 
    azurerm_network_interface.nic_frontend.id,
  ]

#   admin_ssh_key {
#     username   = "adminuser"
#     public_key = file("~/.ssh/id_rsa.pub")
#   }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }
}


