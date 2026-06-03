variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "GCP zone for compute"
  type        = string
  default     = "us-central1-a"
}

variable "project_name" {
  description = "Project name for labeling"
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

variable "network_cidr" {
  description = "VPC subnet CIDR"
  type        = string
  default     = "10.1.0.0/24"
}

variable "machine_type" {
  description = "GCE machine type"
  type        = string
  default     = "e2-micro"
}

variable "gcs_bucket_name" {
  description = "GCS bucket name (globally unique)"
  type        = string
}

variable "db_tier" {
  description = "Cloud SQL instance tier"
  type        = string
  default     = "db-f1-micro"
}

variable "db_username" {
  description = "Cloud SQL user"
  type        = string
  default     = "dbadmin"
  sensitive   = true
}

variable "db_password" {
  description = "Cloud SQL password"
  type        = string
  sensitive   = true
}
