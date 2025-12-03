/**
 * Output values for Private VPC + MySQL + PostgreSQL Setup
 * These outputs help you retrieve resource information easily.
 */

output "network_name" {
  description = "Name of the private VPC network"
  value       = google_compute_network.private_network.name
}

output "private_ip_range" {
  description = "Allocated private IP range for VPC peering"
  value       = google_compute_global_address.private_ip_address.address
}

output "vpc_peering_connection" {
  description = "Service networking VPC connection"
  value       = google_service_networking_connection.private_vpc_connection.peering
}

output "mysql_instance_name" {
  description = "MySQL instance name"
  value       = google_sql_database_instance.instance.name
}

output "mysql_instance_connection_name" {
  description = "MySQL Cloud SQL connection name"
  value       = google_sql_database_instance.instance.connection_name
}

output "postgres_instance_name" {
  description = "PostgreSQL instance name"
  value       = google_sql_database_instance.postgres.name
}

output "postgres_instance_connection_name" {
  description = "PostgreSQL Cloud SQL connection name"
  value       = google_sql_database_instance.postgres.connection_name
}
