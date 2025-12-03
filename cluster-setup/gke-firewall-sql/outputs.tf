/**
 * Outputs for Firewall Egress Configuration
 */

output "firewall_name" {
  description = "The name of the firewall rule created"
  value       = google_compute_firewall.fw-db-egress.name
}

output "firewall_network" {
  description = "The VPC network where the firewall rule is applied"
  value       = google_compute_firewall.fw-db-egress.network
}

output "allowed_ports" {
  description = "List of allowed TCP ports in the firewall rule"
  value       = google_compute_firewall.fw-db-egress.allow[0].ports
}

output "destination_ranges" {
  description = "Destination IP ranges allowed by the firewall rule"
  value       = google_compute_firewall.fw-db-egress.destination_ranges
}

output "priority" {
  description = "Priority of the firewall rule"
  value       = google_compute_firewall.fw-db-egress.priority
}
