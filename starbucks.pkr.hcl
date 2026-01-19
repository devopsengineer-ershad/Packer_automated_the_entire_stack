packer {
  required_plugins {
    azure = {
      source  = "github.com/hashicorp/azure"
      version = "~> 2.5"
    }
  }
}

source "azure-arm" "starbucks" {
  # Authentication
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
  subscription_id = var.subscription_id

  # Source Image Info
  image_publisher = var.image_publisher
  image_offer     = var.image_offer
  image_sku       = var.image_sku
  
  # Destination Image Info
  managed_image_resource_group_name = var.managed_image_resource_group_name
  managed_image_name                = var.managed_image_name
  location                          = var.location
  vm_size                           = var.vm_size
  os_type                           = var.os_type

  azure_tags = {
    dept = "Engineering"
    task = "Image deployment"
  }
}

build {
  sources = ["source.azure-arm.starbucks"]

  provisioner "shell" {
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} sudo -E sh '{{ .Path }}'"
    inline          = ["apt-get update", "apt-get upgrade -y", "apt-get -y install nginx","mkdir -p /var/www/html", "cd /tmp", "git clone https://github.com/devopsinsiders/starbucks-clone.git","cp -r /tmp/starbucks-clone/* /var/www/html/","/usr/sbin/waagent -force -deprovision+user && export HISTSIZE=0 && sync"]
    inline_shebang  = "/bin/sh -x"
  }

}