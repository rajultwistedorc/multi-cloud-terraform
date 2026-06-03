variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

variable "enable_versioning" {
  description = "Enable S3 bucket versioning"
  type        = bool
  default     = true
}

variable "enable_encryption" {
  description = "Enable server-side encryption (AES256)"
  type        = bool
  default     = true
}

variable "block_public_access" {
  description = "Block all public access to the bucket"
  type        = bool
  default     = true
}

variable "lifecycle_expire_days" {
  description = "Days after which noncurrent versions expire (0 = disabled)"
  type        = number
  default     = 90
}

variable "tags" {
  description = "Tags applied to storage resources"
  type        = map(string)
  default     = {}
}
