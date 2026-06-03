variable "name_prefix" {
  description = "Prefix for compute resource names"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet where the instance is launched"
  type        = string
}

variable "security_group_ids" {
  description = "Security groups attached to the instance"
  type        = list(string)
}

variable "associate_public_ip" {
  description = "Associate a public IP with the instance"
  type        = bool
  default     = false
}

variable "user_data" {
  description = "Optional user data script"
  type        = string
  default     = ""
}

variable "root_volume_size_gb" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "tags" {
  description = "Tags applied to compute resources"
  type        = map(string)
  default     = {}
}
