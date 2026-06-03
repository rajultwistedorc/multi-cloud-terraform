output "vpc_name" {
  description = "VPC network name"
  value       = google_compute_network.main.name
}

output "subnet_name" {
  description = "Subnetwork name"
  value       = google_compute_subnetwork.main.name
}

output "compute_instance_name" {
  description = "GCE instance name"
  value       = google_compute_instance.main.name
}

output "compute_instance_self_link" {
  description = "GCE instance self link"
  value       = google_compute_instance.main.self_link
}

output "gcs_bucket_name" {
  description = "GCS bucket name"
  value       = google_storage_bucket.main.name
}

output "gcs_bucket_url" {
  description = "GCS bucket URL"
  value       = google_storage_bucket.main.url
}

output "cloud_sql_connection_name" {
  description = "Cloud SQL connection name for Cloud SQL Proxy"
  value       = google_sql_database_instance.main.connection_name
}

output "cloud_sql_private_ip" {
  description = "Cloud SQL private IP"
  value       = google_sql_database_instance.main.private_ip_address
}
