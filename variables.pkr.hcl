variable "client_id" {
  type        = string
  description = "The Client ID of the Service Principal."
  
}

variable "client_secret" {
  type        = string
  description = "The Client Secret of the Service Principal."
 
}

variable "subscription_id" {
  type        = string
  description = "The Subscription ID for the Azure account."
  
}

variable "tenant_id" {
  type        = string
  description = "The Tenant ID for the Azure account."
  
}

variable "location" {
  type        = string
  description = "The Azure location where resources will be created."
  default     = "westeurope"

}

variable "managed_image_resource_group_name" {
  type        = string
  description = "The name of the Resource Group where the managed image will be stored."
}

variable "managed_image_name" {
  type        = string
  description = "The name of the managed image to be created."
  default     = "starbucks-image"
}

variable "vm_size" {
  type        = string
  description = "The size of the virtual machine to be used during the build process."
  default     = "Standard_D2s_v3"
}

variable "image_publisher" {
  type        = string
  description = "The publisher of the base image."
  default     = "Canonical"

}

variable "image_offer" {
  type        = string
  description = "The offer of the base image."
  default     = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  type        = string
  description = "The SKU of the base image."
  default     = "22_04-lts"
}

variable "os_type" {
  type        = string
  description = "The operating system type of the base image."
  default     = "Linux"
}