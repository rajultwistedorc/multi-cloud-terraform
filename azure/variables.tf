variable "azure_location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "multi-cloud-terraform"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev, staging, or prod."
  }
}

variable "vnet_address_space" {
  description = "Virtual network address space"
  type        = list(string)
  default     = ["10.2.0.0/16"]
}

variable "subnet_prefix" {
  description = "Subnet address prefix"
  type        = string
  default     = "10.2.1.0/24"
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
  default     = "azureuser"
}

variable "storage_account_name" {
  description = "Storage account name (globally unique, lowercase alphanumeric)"
  type        = string
}

variable "sql_admin_login" {
  description = "Azure SQL admin login"
  type        = string
  default     = "sqladmin"
  sensitive   = true
}

variable "sql_admin_password" {
  description = "Azure SQL admin password"
  type        = string
  sensitive   = true
}

variable "sql_sku" {
  description = "Azure SQL database SKU"
  type        = string
  default     = "Basic"
}
